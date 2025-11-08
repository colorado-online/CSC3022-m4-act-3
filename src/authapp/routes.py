"""
Filename: routes.py
Title: M4_Act_3
Description: Session Hijacking Simulation
Author: Colorado Online
Student Name: [Enter your full name here]
"""

from authapp import app, db
from authapp.models import User, Reservation
from authapp.forms import SignUpForm, LoginForm
from flask import render_template, redirect, url_for, request
from flask_login import login_required, login_user, logout_user, current_user
import bcrypt

@app.route('/')
@app.route('/index')
@app.route('/index.html')
def index(): 
    return render_template('index.html')

@app.route('/users/signup', methods=['GET', 'POST'])
def signup():
    form = SignUpForm()
    if form.validate_on_submit():
        if form.passwd.data == form.passwd_confirm.data:
            hashed_passwd = bcrypt.hashpw(form.passwd.data.encode('utf-8'), bcrypt.gensalt())
            new_user = User(id=form.id.data, name=form.name.data, about=form.about.data, passwd=hashed_passwd)
            db.session.add(new_user)
            db.session.commit()
            return redirect(url_for('index'))

    return render_template('signup.html', form=form)

@app.route('/users/login', methods=['GET', 'POST'])
def login():
    form = LoginForm()
    if form.validate_on_submit():
        user = User.query.filter_by(id=form.id.data).first()
        if user and bcrypt.checkpw(form.passwd.data.encode(), user.passwd):
            login_user(user)
            return redirect(url_for('list_reservations'))

    return render_template('login.html', form=form)

@app.route('/users/signout', methods=['GET', 'POST'])
def signout():
    logout_user()
    return redirect(url_for('index'))

@app.route('/reservations')
@login_required
def list_reservations():
    state = request.args.get('state')
    if state: 
        user_reservations = Reservation.query.filter_by(user_id=current_user.id, state=state.upper()).all() 
    else:
        user_reservations = current_user.reservations   
    return render_template('reservations.html', reservations=user_reservations, state=state)
