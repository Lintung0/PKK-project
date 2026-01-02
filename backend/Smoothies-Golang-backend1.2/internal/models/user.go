package models

import "gorm.io/gorm"

type User struct {
	gorm.Model
	Name     string  `json:"name"`
	Email    string  `json:"email" gorm:"unique"`
	Password string  `json:"-"`
	Role     string  `json:"role" gorm:"type:enum('user','admin');default:'user'"`
	Kelas    string  `json:"kelas"`
	Alamat   string  `json:"alamat" gorm:"type:text"`
	Blocked  bool    `json:"blocked" gorm:"default:false"`
	Orders   []Order `gorm:"foreignKey:UserID"`
}
