CONFIG += c++17

TARGET = Hobot_L_T1
TEMPLATE = lib
CONFIG += dynamiclib

RESOURCES += resources.qrc

win32 {
    install_path = $$OUT_PWD
    install_path ~= s,/,\\,g
    QMAKE_POST_LINK += $$quote(cmd /c copy /Y "$$install_path\\release\\$${TARGET}.dll" \
                                              "$$install_path\\..\\..\\Desktop_Qt_6_7_2_MinGW_64_bit\\models")
}

android {
    CONFIG -= android_install
}
