import QtQuick 2.15

Rectangle {
    	width: 1920
    	height: 1080
    	color: "#101010"

    	property real gazeX: 0
    	property real gazeY: 0
	property real baseX: width/2 - 71
	property real baseY: height/2 + 6 


    	MouseArea {
        	anchors.fill: parent
	        hoverEnabled: true

        	onPositionChanged: {
	            	gazeX = (mouse.x / width - 0.5) * 2
            		gazeY = (mouse.y / height - 0.5) * 2
        	}
    	}


	Image {
  		id: base

	        source: "./eye_parts_png/Eye_Down.png"
		
		anchors.centerIn: parent

    	        fillMode: Image.Pad
	        smooth: false
		mipmap: false
	}


	Image {
    		id: skin

	        source: "./eye_parts_png/Skin.png"
		
		anchors.centerIn: parent
		
		anchors.horizontalCenterOffset: 170
	        anchors.verticalCenterOffset: -50
	}	

	Image {
		id: sclera

		source: "./eye_parts_png/Sclera.png"

		anchors.centerIn: parent

                anchors.horizontalCenterOffset: -60
                anchors.verticalCenterOffset: -10 

		Image {
			id: iris_bg

			source: "./eye_parts_png/Iris_Outer.png"

			anchors.centerIn: parent
                        
                        anchors.horizontalCenterOffset: -65 + gazeX*60
                        anchors.verticalCenterOffset: 0 + gazeY * 60

			Image {
				id: iris_color_bg

				source: "./eye_parts_png/Iris_bg.png"

				anchors.centerIn: parent

				anchors.horizontalCenterOffset: 0 + gazeX*2
				anchors.verticalCenterOffset: 10 + gazeY*2
			
				opacity: 0.5
			}

			Image {
				id: pupil_inner

				source: "./eye_parts_png/Pupil_inner.png"

				anchors.centerIn: parent

				anchors.horizontalCenterOffset: -15 + gazeX*7
				anchors.verticalCenterOffset: 50 + gazeY*7
			}

			Image {
				id: pupil_outer

				source: "./eye_parts_png/Pupil_outer.png"

				anchors.centerIn: parent

				anchors.horizontalCenterOffset: -10 + gazeX * 10
				anchors.verticalCenterOffset: 43 + gazeY * 10

				opacity: 0.3
			}

			Image {
				id: iris_main

				source: "./eye_parts_png/Iris_Main.png"

				anchors.centerIn: parent

				anchors.horizontalCenterOffset: 10 + gazeX*5
				anchors.verticalCenterOffset: 80 + gazeY*5
			
				opacity: 0.95
			}

			Image {
				id: shine

				source: "./eye_parts_png/Shine.png"

				anchors.centerIn: parent

				anchors.horizontalCenterOffset: 120
				anchors.verticalCenterOffset: -120
			}




		}

                Image { 
                        id: nerve 
                        
                        source: "./eye_parts_png/Nerve.png"
                        
                        anchors.centerIn: parent
                        
                        anchors.horizontalCenterOffset:-70 + gazeX*10
                        anchors.verticalCenterOffset: -100 + gazeY*10


			Image {
				id: reflection_inner

				source: "./eye_parts_png/Reflection_inner.png"

				anchors.centerIn: nerve
 
				anchors.horizontalCenterOffset: -12 + gazeX * 18 + 0
				anchors.verticalCenterOffset: 33 + gazeY * 24 +65
			
				opacity: 0.75
			}

			Image {
				id: reflection_outer

				source: "./eye_parts_png/Reflection_outer.png"

				anchors.centerIn: nerve

				anchors.horizontalCenterOffset: -10 + gazeX * 30 + 4.5 
				anchors.verticalCenterOffset:  + gazeY *40 + 95
			
				opacity: 0.45
			}



                }
	}

	Image {
		id: begin_mask
		source: "./eye_parts_png/Begin_Mask.png"

		anchors.centerIn: parent

		anchors.horizontalCenterOffset: -750
		anchors.verticalCenterOffset: 190
		
		scale: 1.38
	}
        
	Image {
                id: cheek_mask
                source: "./eye_parts_png/Cheek_Mask_2.png"

                anchors.centerIn: parent

                anchors.horizontalCenterOffset: 600
                anchors.verticalCenterOffset: 230
                
                scale: 1
        }


	Image {
		id: lower_skin
		source: "./eye_parts_png/Lash_lower.png"

		anchors.centerIn: parent

		anchors.horizontalCenterOffset: 190
		anchors.verticalCenterOffset: 35

	}

	Image {
                id: upper_eye_brow
                source: "./eye_parts_png/Upper_Eye_Lash.png"

                anchors.centerIn: parent

                anchors.horizontalCenterOffset: -375
                anchors.verticalCenterOffset: -220
		
		scale: 1.13
        }

	Image {
		id: lid_up
		source: "./eye_parts_png/Brow_Up.png"

		anchors.centerIn: parent

		anchors.horizontalCenterOffset: 68
		anchors.verticalCenterOffset: -82

		visible: gazeY < -0.4
	}

	Image {
		id: lid_mid
		source: "./eye_parts_png/Brow_Mid.png"

		anchors.centerIn: parent

		anchors.horizontalCenterOffset: 68
		anchors.verticalCenterOffset: -82

		visible: gazeY >= -0.4 && gazeY <= 0.4
	}

	Image {
		id: lid_down
		source: "./eye_parts_png/Brow_Down.png"

		anchors.centerIn: parent

		anchors.horizontalCenterOffset: 68
		anchors.verticalCenterOffset: -82

		visible: gazeY > 0.4
	}

	Image {
		id: hair_left
		source: "./eye_parts_png/Left_Hair.png"

                anchors.centerIn: parent
 
                anchors.horizontalCenterOffset: 655
                anchors.verticalCenterOffset: -200

	}

	Image {
		id: cheek
		source: "./eye_parts_png/Cheek.png"

                anchors.centerIn: parent
 
                anchors.horizontalCenterOffset: 0
                anchors.verticalCenterOffset: 300
		
		scale: 1.1
	}


	Image {
		id: hair_mask
		source: "./eye_parts_png/Hair_Mask.png"

                anchors.centerIn: parent
 
                anchors.horizontalCenterOffset: -640
                anchors.verticalCenterOffset: 0

		scale: 1.5
	}

	// Login page
	LoginPanel {
		id: loginPanel

		anchors.fill: parent

		z: 100
	
		//onPointerMoved: function(x, y) {
        		//gazeX = (x / width - 0.5) * 2
     			//gazeY = (y / height - 0.5) * 2
		//}
	}

}
