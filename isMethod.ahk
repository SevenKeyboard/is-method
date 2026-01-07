#Requires AutoHotkey v2.0.0+
;==============================================================
; isMethod — Checks whether a dotted method path exists, with optional parameter-count validation
;
; GitHub: https://github.com/SevenKeyboard/is-method
; Author: SevenKeyboard Ltd. (2026)
; License: MIT License
;==============================================================

/*
#Requires AutoHotkey v2.0
#SingleInstance Force

msgbox isMethod("") ;  false
msgbox isMethod("TopLevelClass") ;  true
msgbox isMethod("TopLevelClass.InnerClass") ;  true
msgbox isMethod("TopLevelClass.InnerClass.staticMethod")      ;  true
msgbox isMethod("TopLevelClass.InnerClass.staticMethod",2)    ;  true
msgbox isMethod("TopLevelClass.InnerClass.staticMethod",1)    ;  false
msgbox isMethod("TopLevelClass.InnerClass.nonExistMethod")    ;  false

Class TopLevelClass
{
    Class InnerClass
    {
        static staticMethod(prm1, prm2)    {
            ;  do nothing
        }
    }
}
*/

isMethod(methodString, paramCount?)    {
    objStrs:=strSplit(methodString,".")
    switch (objStrs.Length)
    {
        case 0:     return false
        case 1:     return hasMethod(%objStrs[1]%, paramCount??unset)
    }
    n:=objStrs.Length-1, i:=0, b:=false
    loop objStrs.Length-1    {
        switch (i:=A_Index)
        {
            case 1:
                if !(b:=hasMethod(%objStrs[i]%, objStrs[i+1], (i==n&&isSet(paramCount)?paramCount:unset)))
                    break
                obj:=%objStrs[i]%
            default:
                if !(b:=hasMethod(obj.%objStrs[i]%, objStrs[i+1], (i==n&&isSet(paramCount)?paramCount:unset)))
                    break
                obj:=obj.%objStrs[i]%
        }
    }
    return b
}