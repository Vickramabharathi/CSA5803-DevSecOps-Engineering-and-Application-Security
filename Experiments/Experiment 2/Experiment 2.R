# Install once
# install.packages("DiagrammeR")

library(DiagrammeR)

grViz("

digraph DevSecOps {

graph [
    layout = dot,
    rankdir = LR,
    bgcolor = white,
    fontname = Cambria,
    fontsize = 22,
    labelloc = t,
    label = 'DevSecOps Lifecycle Workflow'
]

node [
    shape = box,
    style = 'rounded,filled',
    fillcolor = '#D9EAD3',
    color = '#2F5597',
    fontcolor = black,
    fontname = Cambria,
    fontsize = 14,
    penwidth = 2
]

edge [
    color = '#404040',
    penwidth = 2,
    arrowsize = 0.8,
    fontname = Cambria,
    fontsize = 11
]

Planning
Coding
Building
Testing
Release
Deployment
Operations
Monitoring

Planning   -> Coding
Coding     -> Building
Building   -> Testing
Testing    -> Release
Release    -> Deployment
Deployment -> Operations
Operations -> Monitoring

Monitoring -> Planning [
    color = '#C00000',
    fontcolor = '#C00000',
    penwidth = 2.5,
    label = 'Continuous Feedback'
]

Risk [
shape=note
style='filled'
fillcolor='#FFF2CC'
color='#BF9000'
fontname=Cambria
label='Risk Assessment'
]

SecureCode [
shape=note
style='filled'
fillcolor='#FFF2CC'
color='#BF9000'
fontname=Cambria
label='Secure Coding'
]

Scan [
shape=note
style='filled'
fillcolor='#FFF2CC'
color='#BF9000'
fontname=Cambria
label='Dependency Scan'
]

SAST [
shape=note
style='filled'
fillcolor='#FFF2CC'
color='#BF9000'
fontname=Cambria
label='SAST / DAST'
]

Approval [
shape=note
style='filled'
fillcolor='#FFF2CC'
color='#BF9000'
fontname=Cambria
label='Security Approval'
]

Secrets [
shape=note
style='filled'
fillcolor='#FFF2CC'
color='#BF9000'
fontname=Cambria
label='Secrets Management'
]

IR [
shape=note
style='filled'
fillcolor='#FFF2CC'
color='#BF9000'
fontname=Cambria
label='Incident Response'
]

Threat [
shape=note
style='filled'
fillcolor='#FFF2CC'
color='#BF9000'
fontname=Cambria
label='Threat Monitoring'
]

Planning   -> Risk       [style=dashed color='#2E8B57']
Coding     -> SecureCode [style=dashed color='#2E8B57']
Building   -> Scan       [style=dashed color='#2E8B57']
Testing    -> SAST       [style=dashed color='#2E8B57']
Release    -> Approval   [style=dashed color='#2E8B57']
Deployment -> Secrets    [style=dashed color='#2E8B57']
Operations -> IR         [style=dashed color='#2E8B57']
Monitoring -> Threat     [style=dashed color='#2E8B57']

}
")