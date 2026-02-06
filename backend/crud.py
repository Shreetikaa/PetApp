from sqlalchemy.orm import Session
import models, schemas

# Pets
def create_pet(db: Session, pet: schemas.PetCreate):
    new_pet = models.Pet(**pet.dict())
    db.add(new_pet)
    db.commit()
    db.refresh(new_pet)
    return new_pet

def get_pets(db: Session):
    return db.query(models.Pet).all()

# Appointments
def create_appointment(db: Session, appointment: schemas.AppointmentCreate):
    new_appointment = models.Appointment(**appointment.dict())
    db.add(new_appointment)
    db.commit()
    db.refresh(new_appointment)
    return new_appointment

def get_appointments(db: Session, pet_id: int):
    return db.query(models.Appointment).filter(models.Appointment.pet_id==pet_id).all()

# Diet
def create_diet(db: Session, diet: schemas.DietCreate):
    new_diet = models.Diet(**diet.dict())
    db.add(new_diet)
    db.commit()
    db.refresh(new_diet)
    return new_diet

def get_diet(db: Session, pet_id: int):
    return db.query(models.Diet).filter(models.Diet.pet_id==pet_id).all()

# Medication
def create_medication(db: Session, med: schemas.MedicationCreate):
    new_med = models.Medication(**med.dict())
    db.add(new_med)
    db.commit()
    db.refresh(new_med)
    return new_med

def get_medications(db: Session, pet_id: int):
    return db.query(models.Medication).filter(models.Medication.pet_id==pet_id).all()
