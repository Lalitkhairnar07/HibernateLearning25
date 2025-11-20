package com.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "student_detail")
public class StudentDetailEntityﾠ {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	Integer studentDetailId;
	
//	Integer personId; //user
    String fatherName;
	String fatherContactNum;
	String motherName;
	String motherContactNum;
	String address;
	String school_college_name;
	String standard;
	String stream;
	String dateOfBirth;
//	String profilePicURL;
//	
	
	@OneToOne
	@JoinColumn(name = "personId")
	PersonEntity personEntity;

	public Integer getStudentDetailId() {
		return studentDetailId;
	}

	public void setStudentDetailId(Integer studentDetailId) {
		this.studentDetailId = studentDetailId;
	}

	public String getFatherName() {
		return fatherName;
	}

	public void setFatherName(String fatherName) {
		this.fatherName = fatherName;
	}

	public String getFatherContactNum() {
		return fatherContactNum;
	}

	public void setFatherContactNum(String fatherContactNum) {
		this.fatherContactNum = fatherContactNum;
	}

	public String getMotherName() {
		return motherName;
	}

	public void setMotherName(String motherName) {
		this.motherName = motherName;
	}

	public String getMotherContactNum() {
		return motherContactNum;
	}

	public void setMotherContactNum(String motherContactNum) {
		this.motherContactNum = motherContactNum;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getSchool_college_name() {
		return school_college_name;
	}

	public void setSchool_college_name(String school_college_name) {
		this.school_college_name = school_college_name;
	}

	public String getStandard() {
		return standard;
	}

	public void setStandard(String standard) {
		this.standard = standard;
	}

	public String getStream() {
		return stream;
	}

	public void setStream(String stream) {
		this.stream = stream;
	}

	public String getDateOfBirth() {
		return dateOfBirth;
	}

	public void setDateOfBirth(String dateOfBirth) {
		this.dateOfBirth = dateOfBirth;
	}

	public PersonEntity getPersonEntity() {
		return personEntity;
	}

	public void setPersonEntity(PersonEntity personEntity) {
		this.personEntity = personEntity;
	}

	
	
}
