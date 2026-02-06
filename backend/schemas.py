from pydantic import BaseModel

# Pet
class PetCreate(BaseModel):
    name: str
    breed: str
    age: int
    weight: int
    allergies: str

class PetResponse(PetCreate):
    id: int
    class Config:
        orm_mode = True

# Appointment
class AppointmentCreate(BaseModel):
    pet_id: int
    date: str
    description: str

class AppointmentResponse(AppointmentCreate):
    id: int
    class Config:
        orm_mode = True

# Diet
class DietCreate(BaseModel):
    pet_id: int
    diet_info: str

class DietResponse(DietCreate):
    id: int
    class Config:
        orm_mode = True

# Medication
class MedicationCreate(BaseModel):
    pet_id: int
    name: str
    dosage: str
    frequency: str

class MedicationResponse(MedicationCreate):
    id: int
    class Config:
        orm_mode = True
