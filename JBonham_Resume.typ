#import "@preview/fontawesome:0.6.0": *
#import "template.typ": *

#let links = [
  #link("https://jwillb.net")[#fa-icon("globe", solid: true) #underline("jwillb.net")] |
  #link("mailto:jonathanwbon+inquiry@protonmail.com")[#fa-icon("envelope", solid: true) #underline("jonathanwbon@protonmail.com")] |
  #link("https://linkedin.com/in/jwillb")[#fa-icon("linkedin") #underline("in/jwillb")] |
  #link("https://github.com/jwillb")[#fa-icon("github") #underline("jwillb")]
]

#let my_education = school("University of Alberta",
  "BSc Computing Science - Specialization",
  "Sep 2023",
  "Present"
)

#let my_experience = [
  #experience("Software Development Intern",
    "ISS Mine Safety",
    "Python, C++, Linux, Docker",
    "May 2026",
    "Present",
    "Edmonton, AB",
    [
      - Designed a sensor data ingestion pipeline processing raw hex-encoded XBee radio payloads, with automatic boot-time computation and GPS fallback for clock synchronization.
      - Engineered a Raspberry Pi network bridge configured as a virtual USB drive, enabling remote file uploads to an air-gapped laser engraver via a custom web interface.
      - Developed a custom SVG processing pipeline to optimize engraver toolpaths, using rasterization for multi-outline generation and path filtering to remove redundant segments and jagged edges.
    ]
  )
  #experience("Software Co-Lead (Formerly Member)",
    "The Autonomous Robotic Vehicle Project",
    "Python, C++, ROS 2, Docker",
    "Aug 2025",
    "Present",
    "Edmonton, AB",
    [
      - Managing a team of 20+ students working on various projects in topics like computer vision, visual servoing, PID control, and embedded software.
      - Led on-site root-cause analysis of a critical sensor failure at the 2026 RoboSub competition.
      - Designing an optical flow pipeline to correct bad sensor data.
      - Leading development on a hardware-in-the-loop (HIL) simulation framework to validate autonomous behavior and control systems before underwater deployment.
    ]
  )
  #experience("Robotics Intern",
    "Servier Virtual Cardiac Center | University of Alberta",
    "Java, C++, Python",
    "Jan 2026",
    "May 2026",
    "Edmonton, AB",
    [
      - Brought up a KUKA LBR Med 7 collaborative arm and wrote the control code for a basic cardiac imaging acquisition routine, configuring force parameters and ESM safety states for safe human-robot interaction.
    ]
  )
  #experience("Teaching Assistant",
    "CMPUT 201 | University of Alberta",
    "C, Linux, Git, Bash",
    "Sep 2025",
    "Dec 2025",
    "Edmonton, AB",
    [
      - Evaluated code and mentored 500+ students on C, memory management, and Linux in labs of 100+ people.
    ]
  )
]

#let my_projects = [
  #project([
    Two-Wheeled Balancing Robot | #link("https://jwillb.net/projects/robot")[#underline("Website")]
    ],
    "Python, C++, Linux, Zenoh",
    "Sep 2025",
    "Present",
    [
      - Rebuilt an ESP-32/FreeRTOS PID balancing robot on a Raspberry Pi Zero 2W using Zenoh, since 512 MiB of RAM isn't enough to run ROS 2 and the control loop.
      - Diagnosed the first build's failures as motor torque, supply current and a 1.2 A motor driver limit, then redesigned the chassis and power path.
    ]
  )
  #project([
    Visual Servoing Control System | #link("https://jwillb.net/projects/visual-servo")[#underline("Website")]
    ],
    "Python, NumPy, Docker",
    "Mar 2025",
    "Aug 2025",
    [
      - Developed a visual servo based control system that aligns the robot to a target using the error between the current and target image points, as a ROS 2 action server with feedback and cancellation.
      - Shipped on the robot for RoboSub 2025 with Y/Z alignment only, after control board faults made movement unreliable.
    ]
  )
]

#let my_skills = skills([
  *Languages*: Python, C, C++, Java \
  *Embedded*: ESP-IDF, FreeRTOS, I2C, PWM, PID control \
  *Tools*: Linux, Git, GitHub Actions, Docker \
  *Libraries*: ROS 2, Zenoh, NumPy, SQLite
])

#resume(
  "Jonathan Bonham",
  links,
  my_education,
  my_experience,
  my_projects,
  my_skills
)
