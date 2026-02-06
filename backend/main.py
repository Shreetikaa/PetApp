from fastapi import FastAPI, Depends
from sqlalchemy.orm import Session
import models, schemas, crud
from database import SessionLocal, engine

models.Base.metadata.create_all(bind=engine)
app = FastAPI(title="Pet App API")

def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

# Pets
@app.post("/pets/", response_model=schemas.PetResponse)
def add_pet(pet: schemas.PetCreate, db: Session = Depends(get_db)):
    return crud.create_pet(db, pet)

@app.get("/pets/", response_model=list[schemas.PetResponse])
def list_pets(db: Session = Depends(get_db)):
    return crud.get_pets(db)

# Appointments
@app.post("/appointments/", response_model=schemas.AppointmentResponse)
def add_appointment(appointment: schemas.AppointmentCreate, db: Session = Depends(get_db)):
    return crud.create_appointment(db, appointment)

@app.get("/appointments/{pet_id}/", response_model=list[schemas.AppointmentResponse])
def list_appointments(pet_id: int, db: Session = Depends(get_db)):
    return crud.get_appointments(db, pet_id)

# Diet
@app.post("/diet/", response_model=schemas.DietResponse)
def add_diet(diet: schemas.DietCreate, db: Session = Depends(get_db)):
    return crud.create_diet(db, diet)

@app.get("/diet/{pet_id}/", response_model=list[schemas.DietResponse])
def list_diet(pet_id: int, db: Session = Depends(get_db)):
    return crud.get_diet(db, pet_id)

# Medication
@app.post("/medications/", response_model=schemas.MedicationResponse)
def add_medication(med: schemas.MedicationCreate, db: Session = Depends(get_db)):
    return crud.create_medication(db, med)

@app.get("/medications/{pet_id}/", response_model=list[schemas.MedicationResponse])
def list_medications(pet_id: int, db: Session = Depends(get_db)):
    return crud.get_medications(db, pet_id)
