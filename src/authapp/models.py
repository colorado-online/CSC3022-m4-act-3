"""
Filename: models.py
Title: M4_Act_3
Description: Session Hijacking Simulation
Author: Colorado Online
Student Name: [Enter your full name here]
"""

from authapp import db 
from flask_login import UserMixin
from sqlalchemy.sql import func

class User(db.Model, UserMixin):
    __tablename__ = 'users'
    id = db.Column(db.String(25), primary_key=True)
    name = db.Column(db.String(50))
    about = db.Column(db.String(250))
    passwd = db.Column(db.LargeBinary)
    reservations = db.relationship('Reservation', backref='user', lazy=True)

class Reservation(db.Model):
    __tablename__ = 'reservations'
    id = db.Column(db.Integer, primary_key=True)
    restaurant_name = db.Column(db.String(100), nullable=False)
    city = db.Column(db.String(100), nullable=False)
    state = db.Column(db.String(2), nullable=False)  # US state abbreviation
    reservation_date = db.Column(db.DateTime, nullable=False, default=func.now())
    user_id = db.Column(db.String(25), db.ForeignKey('users.id'), nullable=False)
