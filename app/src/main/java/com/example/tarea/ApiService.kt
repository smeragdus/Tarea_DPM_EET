package com.example.tarea

import com.example.tarea.data.User
import retrofit2.http.GET

interface ApiService {
    @GET("usuario")
    suspend fun getUsers(): List<User>
}