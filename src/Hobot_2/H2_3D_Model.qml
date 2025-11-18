import QtQuick
import QtQuick3D
import Apps.Mode3D

Node {
    id: root
    property JointAngle joint_1: JointAngle {
        offset: 90
        inverted: true
        min: 0; max: 135
        onUserValueChanged: console.log("joint 1:", userValue)
        property real currentAngle
        onValueChanged: {
            joint_2.setValue(joint_2.currentAngle - value + currentAngle)
            currentAngle = value
        }
    }
    property JointAngle joint_2: JointAngle {
        property real currentAngle: value
        offset: 90
        inverted: true
        min: 0; max: 180
        //onUserValueChanged: console.log("joint 2:", userValue)
    }
    property JointAngle grub: JointAngle {
        //offset: 180
        inverted: true
        min: 0; max: 70
    }

    PrincipledMaterial {
        id: node211_170_32_material
        objectName: "211,170,32"
        baseColor: "#ffd3aa20"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node215_208_192_material
        objectName: "215,208,192"
        baseColor: "#ffd7d0c0"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node234_132_102_material
        objectName: "234,132,102"
        baseColor: "#ffea8466"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node0_14_87_material
        objectName: "0,14,87"
        baseColor: "#ff000e57"
        roughness: 0.44098299741744995
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node235_235_235_material
        objectName: "235,235,235"
        baseColor: "#ffebebeb"
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node255_232_158_material
        objectName: "255,232,158"
        baseColor: "#ffffe89e"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node255_255_255_material
        objectName: "255,255,255"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node0_82_165_material
        objectName: "0,82,165"
        baseColor: "#ff0052a5"
        roughness: 0.45227742195129395
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node33_138_33_material
        objectName: "33,138,33"
        baseColor: "#ff218a21"
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node0_0_0_material
        objectName: "0,0,0"
        baseColor: "#ff000000"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node10_10_10_material
        objectName: "10,10,10"
        baseColor: "#ff0a0a0a"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node25_25_25_material
        objectName: "25,25,25"
        baseColor: "#ff191919"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node40_40_40_material
        objectName: "40,40,40"
        baseColor: "#ff282828"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node50_50_50_material
        objectName: "50,50,50"
        baseColor: "#ff323232"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node64_64_64_material
        objectName: "64,64,64"
        baseColor: "#ff404040"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node76_76_76_material
        objectName: "76,76,76"
        baseColor: "#ff4c4c4c"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node127_127_127_material
        objectName: "127,127,127"
        baseColor: "#ff7f7f7f"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    SpecularGlossyMaterial {
        id: node140_140_140_material
        objectName: "140,140,140"
        //albedoColor: "white"
        //specularColor: "#8c8c8c"
        specularColor: Qt.rgba(0.87, 0.87, 0.87, 1)
        glossiness: 0.7
    }
    PrincipledMaterial {
        id: node207_207_207_material
        objectName: "207,207,207"
        baseColor: "#ffcfcfcf"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node222_222_222_material
        objectName: "222,222,222"
        baseColor: "#ffdedede"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node0_124_165_material
        objectName: "0,124,165"
        baseColor: "#ff007ca5"
        roughness: 0.45227742195129395
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node164_157_153_material
        objectName: "164,157,153"
        baseColor: "#ffa49d99"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node170_178_196_material
        objectName: "170,178,196"
        baseColor: "#ffaab2c4"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node224_223_219_material
        objectName: "224,223,219"
        baseColor: "#ffe0dfdb"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node229_235_237_material
        objectName: "229,235,237"
        baseColor: "#ffe5ebed"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node212_171_33_material
        objectName: "212,171,33"
        baseColor: "#ffd4ab21"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node202_209_238_material
        objectName: "202,209,238"
        baseColor: "#ffcad1ee"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node255_247_185_material
        objectName: "255,247,185"
        baseColor: "#fffff7b9"
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        depthDrawMode: Material.AlwaysDepthDraw
        indexOfRefraction: 1.4500000476837158
        opacity: 0.8
    }
    SpecularGlossyMaterial {
        id: node255_220_64_material
        objectName: "255,220,64"
        albedoColor: "#ffdc40"
        specularColor: Qt.rgba(0.8, 0.8, 0.8, 1)
        glossiness: 0.5
    }
    PrincipledMaterial {
        id: node158_105_51_material
        objectName: "158,105,51"
        baseColor: "#ff9e6933"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node255_255_0_material
        objectName: "255,255,0"
        baseColor: "#ffffff00"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node0_255_0_material
        objectName: "0,255,0"
        baseColor: "#ff00ff00"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }
    PrincipledMaterial {
        id: node247_197_91_material
        objectName: "247,197,91"
        baseColor: "#fff7c55b"
        roughness: 0.5527864098548889
        cullMode: PrincipledMaterial.NoCulling
        alphaMode: PrincipledMaterial.Opaque
        indexOfRefraction: 1.4500000476837158
    }

    Model {
        id: base
        objectName: "base"
        source: "qrc:/hobot_2/meshes/base.mesh"
        materials: [
            node0_124_165_material,
            node0_82_165_material,
            node33_138_33_material,
            node0_0_0_material,
            node10_10_10_material,
            node25_25_25_material,
            node40_40_40_material,
            node50_50_50_material,
            node64_64_64_material,
            node76_76_76_material,
            node127_127_127_material,
            node140_140_140_material,
            node207_207_207_material,
            node222_222_222_material,
            node255_255_255_material,
            node164_157_153_material,
            node170_178_196_material,
            node224_223_219_material,
            node229_235_237_material,
            node212_171_33_material,
            node202_209_238_material,
            node255_247_185_material,
            node255_220_64_material,
            node158_105_51_material,
            node255_255_0_material,
            node0_255_0_material,
            node247_197_91_material,
            node255_232_158_material,
            node211_170_32_material,
            node215_208_192_material,
            node234_132_102_material,
            node0_14_87_material
        ]
        JointNode {
            id: crank
            objectName: "crank"
            jointAngle: root.joint_2
            angle: joint_1.value + joint_2.value
            position: Qt.vector3d(0, 110.25, 29)
            source: "qrc:/hobot_2/meshes/crank.mesh"
            materials: [
                node0_14_87_material,
                node0_82_165_material,
                node0_124_165_material,
                node64_64_64_material,
                node140_140_140_material,
                node255_220_64_material
            ]
            JointNode {
                id: rod_j2
                objectName: "rod_j2"
                jointAngle: root.joint_1
                angle: -root.joint_2.value
                position: Qt.vector3d(40, 0, -15)
                source: "qrc:/hobot_2/meshes/rod.mesh"
                materials: [
                    node0_124_165_material
                ]
            }
        }
        JointNode {
            id: joint_1_node
            objectName: "joint_1"
            jointAngle: root.joint_1
            position: Qt.vector3d(0, 110.25, 0)
            source: "qrc:/hobot_2/meshes/joint_1.mesh"
            materials: [
                node0_14_87_material,
                node0_82_165_material,
                node0_124_165_material,
                node64_64_64_material,
                node140_140_140_material,
                node255_220_64_material
            ]
            JointNode {
                id: joint_2_node
                objectName: "joint_2"
                jointAngle: root.joint_2
                position: Qt.vector3d(0, 120, 0)
                source: "qrc:/hobot_2/meshes/joint_2.mesh"
                materials: [
                    node0_14_87_material,
                    node0_82_165_material,
                    node0_124_165_material,
                    node140_140_140_material
                ]
                JointNode {
                    id: grub_node
                    objectName: "grub"
                    jointAngle: root.joint_2
                    angle: -joint_1.value - joint_2.value
                    eventFilterJoint: joint_2_node
                    position: Qt.vector3d(-120, 0, 0)
                    source: "qrc:/hobot_2/meshes/grub.mesh"
                    materials: [
                        node0_14_87_material,
                        node0_82_165_material,
                        node64_64_64_material,
                        node140_140_140_material
                    ]
                    JointNode {
                        id: crank_finger_left
                        objectName: "crank_finger_left"
                        jointAngle: root.grub
                        rotationAxis: Qt.vector3d(0, 1, 0)
                        angle: root.grub.value + Math.PI
                        position: Qt.vector3d(-16.5, -18.3, 12.5)
                        //rotation: Qt.quaternion(-4.37114e-08, 0, 1, 0)
                        //eulerRotation: Qt.vector3d(180, 0, 180)
                        source: "qrc:/hobot_2/meshes/crank_finger_left.mesh"
                        materials: [
                            node0_14_87_material,
                            node0_82_165_material,
                            node140_140_140_material,
                            node235_235_235_material,
                            node255_220_64_material
                        ]
                        JointNode {
                            id: finger_left
                            objectName: "finger_left"
                            jointAngle: root.grub
                            rotationAxis: Qt.vector3d(0, 1, 0)
                            angle: -root.grub.value
                            eventFilterJoint: rod_finger_left
                            position: Qt.vector3d(3.71547e-06, -4.89999, -30)
                            source: "qrc:/hobot_2/meshes/finger_left.mesh"
                            materials: [
                                node0_124_165_material,
                                node140_140_140_material
                            ]
                        }
                    }
                    JointNode {
                        id: crank_finger_right
                        objectName: "crank_finger_right"
                        jointAngle: root.grub
                        rotationAxis: Qt.vector3d(0, 1, 0)
                        angle: -root.grub.value
                        position: Qt.vector3d(-16.5, -18.3, -12.5)
                        source: "qrc:/hobot_2/meshes/crank_finger_right.mesh"
                        materials: [
                            node0_14_87_material,
                            node0_82_165_material,
                            node140_140_140_material,
                            node235_235_235_material,
                            node255_220_64_material
                        ]
                        JointNode {
                            id: finger_right
                            objectName: "finger_right"
                            jointAngle: root.grub
                            rotationAxis: Qt.vector3d(0, 1, 0)
                            angle: root.grub.value
                            eventFilterJoint: rod_finger_right
                            position: Qt.vector3d(0, -4.89999, -30)
                            source: "qrc:/hobot_2/meshes/finger_right.mesh"
                            materials: [
                                node0_124_165_material,
                                node140_140_140_material
                            ]
                        }
                    }
                    JointNode {
                        id: rod_finger_left
                        objectName: "rod_finger_left"
                        jointAngle: root.grub
                        rotationAxis: Qt.vector3d(0, 1, 0)
                        angle: root.grub.value + Math.PI
                        position: Qt.vector3d(-41.5, -25, 4.857)
                        source: "qrc:/hobot_2/meshes/rod_finger_left.mesh"
                        materials: [
                            node0_14_87_material,
                            node0_124_165_material,
                            node140_140_140_material
                        ]
                    }
                    JointNode {
                        id: rod_finger_right
                        objectName: "rod_finger_right"
                        jointAngle: root.grub
                        rotationAxis: Qt.vector3d(0, 1, 0)
                        angle: -root.grub.value
                        position: Qt.vector3d(-41.5, -25, -4.857)
                        source: "qrc:/hobot_2/meshes/rod_finger_right.mesh"
                        materials: [
                            node0_14_87_material,
                            node0_124_165_material,
                            node140_140_140_material
                        ]
                    }
                }
            }
            JointNode {
                id: rocker_arm
                objectName: "rocker_arm"
                jointAngle: root.joint_1
                angle: -root.joint_1.value
                //gearRatio: -1
                eventFilterJoint: joint_1_node
                position: Qt.vector3d(0, 120, -25)
                source: "qrc:/hobot_2/meshes/rocker_arm.mesh"
                materials: [
                    node0_124_165_material,
                    node140_140_140_material,
                    node0_14_87_material,
                    node0_82_165_material
                ]
                JointNode {
                    id: rod_tool
                    objectName: "rod_tool"
                    jointAngle: root.joint_2
                    angle: root.joint_1.value + root.joint_2.value + Math.PI / 2
                    //gearRatio: -1
                    position: Qt.vector3d(-16, 27.713, -1.8)
                    //rotation: Qt.quaternion(0.707107, 0, 0, 0.707107)
                    //scale: Qt.vector3d(1, 1, 1)
                    source: "qrc:/hobot_2/meshes/rod.mesh"
                    materials: [
                        node0_124_165_material
                    ]
                }
            }
        }
        JointNode {
            id: rod_j1
            objectName: "rod_j1"
            jointAngle: root.joint_1
            position: Qt.vector3d(37.588, 123.931, -28.5)
            source: "qrc:/hobot_2/meshes/rod.mesh"
            materials: [
                node0_124_165_material
            ]
        }
        Model {
            id: wheel_left
            objectName: "wheel_left"
            position: Qt.vector3d(-9.75, 33, 60.4)
            source: "qrc:/hobot_2/meshes/wheel_left.mesh"
            materials: [
                node0_82_165_material,
                node64_64_64_material,
                node140_140_140_material,
                node255_220_64_material
            ]
        }
        Model {
            id: wheel_right
            objectName: "wheel_right"
            position: Qt.vector3d(-9.75, 33, -60.4)
            rotation: Qt.quaternion(-4.37114e-08, 1, 0, 0)
            source: "qrc:/hobot_2/meshes/wheel_right.mesh"
            materials: [
                node0_82_165_material,
                node64_64_64_material,
                node140_140_140_material,
                node255_220_64_material
            ]
        }
    }
}
