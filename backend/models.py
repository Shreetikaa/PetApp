from sqlalchemy import Column, Integer, String, Date

from database import Base

class Pet(Base):
    __tablename__ = "pets"
    id = Column(Integer, primary_key=True, index=True)
    name = Column(String)
    breed = Column(String)
    age = Column(Integer)
    weight = Column(Integer)
    allergies = Column(String)

class Appointment(Base):
    __tablename__ = "appointments"
    id = Column(Integer, primary_key=True, index=True)
    pet_id = Column(Integer)
    date = Column(String)
    description = Column(String)

class Diet(Base):
    __tablename__ = "diet"
    id = Column(Integer, primary_key=True, index=True)
    pet_id = Column(Integer)
    diet_info = Column(String)

class Medication(Base):
    __tablename__ = "medications"
    id = Column(Integer, primary_key=True, index=True)
    pet_id = Column(Integer)
    name = Column(String)
    dosage = Column(String)
    frequency = Column(String)
