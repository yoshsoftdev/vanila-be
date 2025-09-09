# -*- coding:utf-8 -*-
"""
@Time : 2022/4/24 10:11 AM
@Maintainer: dgos
@Des: commonly used type
"""
from typing import List


def res_antd(data: List = None, total: int = 0, code: bool = True):
    """
    return ant-design-table format
    :param code:
    :param data:
    :param total:
    :return:
    """
    if data is None:
        data = []
    result = {
        "success": code,
        "data": data,
        "total": total
    }
    return result


def base_response(code, msg, data=None):
    """base return format"""
    if data is None:
        data = []
    result = {
        "code": code,
        "message": msg,
        "data": data
    }
    return result


def success(data=None, msg=''):
    """success return format"""
    return base_response(200, msg, data)


def fail(code=-1, msg='', data=None):
    """fail return format"""
    return base_response(code, msg, data)
