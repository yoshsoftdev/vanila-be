# -*- coding:utf-8 -*-
"""
@Created on : 2022/4/22 22:02
@Maintainer: dgos
@Des: Configuration file - Simplified for login and roles only
"""

import os
from typing import List
from dotenv import find_dotenv, load_dotenv
from pydantic import BaseSettings


class Config(BaseSettings):
    # Load environment variables
    load_dotenv(find_dotenv(), override=True)
    
    # Debug mode
    APP_DEBUG: bool = True
    
    # Project info
    VERSION: str = "5.0.2"
    PROJECT_NAME: str = os.getenv('PROJECT_NAME', 'PJVMS Login & Roles')
    DESCRIPTION: str = 'Simple login and role management API. <a href="/redoc" target="_blank">Documentation</a>'
    
    # CORS settings
    CORS_ORIGINS: List = ["*"]
    CORS_ALLOW_CREDENTIALS: bool = True
    CORS_ALLOW_METHODS: List = ["*"]
    CORS_ALLOW_HEADERS: List = ["*"]
    
    # Session settings
    SECRET_KEY: str = 'session'
    SESSION_COOKIE: str = "session_id"
    SESSION_MAX_AGE: int = 14 * 24 * 60 * 60
    
    # JWT settings
    JWT_SECRET_KEY: str = "09d25e094faa6ca2556c818166b7a9563b93f7099f6f0f4caa6cf63b88e8d3e7"
    JWT_ALGORITHM: str = "HS256"
    JWT_ACCESS_TOKEN_EXPIRE_MINUTES: int = 24 * 60

    # Swagger UI
    SWAGGER_UI_OAUTH2_REDIRECT_URL: str = "/docs/oauth2-redirect"


settings = Config()
