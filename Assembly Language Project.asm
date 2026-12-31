#Assembly Language project
#This program collect details of customers to plan their events and displays the financial report.

.data
newline :  .asciiz "\n"



#PROGRAM INTRO
Intro_one : .asciiz " Welcome to my Financial System for an Event planning Comapny ! \n"
Intro_two : .asciiz  "This program takes the customer information and sets up a price depending on the selected event  and financial details such as credit score .\n"
Intro_three: .asciiz  "Let's Start ! \n"

#####################################################################################################################
#USER INFORMATION
Name : .asciiz "Enter customer name: "
Name_buffer: .space 50 

Address : .asciiz "Address: "
Address_buffer : .space 50

DOB :  .asciiz "Enter your date of birth: "
DOB_buffer: .space 20

Banking : .asciiz "Banking Information"
Card_number : .asciiz "Enter your credit card number: "

Cardholder_name : .asciiz "Card holder name: "
Cardholder_name_buffer : .space 50

Expiration_date: .asciiz  "Expiration date: "
Expiration_date_buffer : .space 20

CVV : .asciiz "CVV:  "

Credit_score : .asciiz  "Enter your credit score: "    #to determine the guarantee fee of the customer
######################################################################################################################

#MENUS

menu_prompt: .asciiz "The following menus are the different event packages you can choose from: \n"  #Each package correlates to its own separate price.
e_one : .asciiz " Personal package ( Birthdays , Graduation, Anniversary,  etc )  -  1 \n"  
e_two:  .asciiz  "Coporate package ( Conferences, Seminars, Product Launch, Seminars, etc)  -  2 \n" 
e_three: .asciiz   "Social package ( Festivals and cultural events, Non- profit and fund raising, Sports event, etc) - 3\n "
e_prompt:  .asciiz " Please enter a menu number or 4 to end program.\n" 

men_one: .asciiz "You are in menu one: PersonalPackage - $15 000 \n"
men_two: .asciiz " You are in menu two: Coporate Pakage - $30 000 \n"
men_three: .asciiz "You are in menu three: Social Package  - $50 000  \n"

######################################################################################################################
#SERVICE AND GUARNTEE FEE 
#Based on the credit score the program will give a discount for the guarantee fee

guarantee_msg: .asciiz "The Guarantee fee for the package is $2000"

service_msg: .asciiz "The service fee is $1000"

base_guarantee: .word 2000 #Guarantee fee is $2000
service_fee: .word 1000 #Service fee is $1000 for the event

 # The guarantee fee with great credit score is 20% off guarantee fee.
 #                                 with good credit score is 15% off guarantee fee
 #                                  with okay credit score is 7% off guarntee fee 
 #                                  with a bad credit will not be offered services 

 
badcredit_msg: .asciiz "Service Denied! Credit score is too low." 
total_price: .asciiz "Total price (Package + Service Fee  + Guarantee Fee): $"                   


########################################################################################################################

#MAIN PROGRAM  CODE
.text
.globl main
main:


#Printing Intro
li $v0, 4
la $a0, Intro_one
syscall

li $v0, 4
la $a0, Intro_two
syscall

li $v0, 4
la $a0, Intro_three
syscall


#Displaying customer information . 
li $v0, 4
la $a0, Name
syscall

li $v0, 8
la $a0, Name_buffer
li $a1, 50
syscall

li $v0, 4
la $a0, newline
syscall

li $v0, 4
la $a0, Address
syscall

li $v0, 8
la $a0, Address_buffer
li $a1, 50
syscall


li $v0, 4
la $a0, newline
syscall


li $v0, 4
la $a0, DOB
syscall

li $v0, 8
la $a0, DOB_buffer
li $a1, 20
syscall


li $v0, 4
la $a0, newline
syscall


li $v0, 4
la $a0, newline
syscall


li $v0, 4
la $a0, Banking
syscall


li $v0, 4
la $a0, newline
syscall


li $v0, 4
la $a0, Card_number
syscall

li $v0, 5
syscall
move $t0, $v0

move $a0, $t0
li $v0, 1
syscall


li $v0, 4
la $a0, newline
syscall


li $v0, 4
la $a0, Cardholder_name
syscall

li $v0, 8
la $a0, Cardholder_name_buffer
li $a1, 50
syscall


li $v0, 4
la $a0, newline
syscall


li $v0, 4
la $a0, Expiration_date
syscall

li $v0, 8
la $a0, Expiration_date_buffer
li $a1, 20
syscall

li $v0, 4
la $a0, newline
syscall

li $v0, 4
la $a0, CVV
syscall

li $v0, 5
syscall
move $t1, $v0

move $a0, $t1
li $v0, 1
syscall

li $v0, 4
la $a0, newline
syscall


li $v0, 4
la $a0, Credit_score
syscall

li $v0, 5
syscall
move $t2, $v0    #Credit score will be stored in $t2 to be used in future calculations for the guarantee fee.

move $a0, $t2
li $v0, 1
syscall

li $v0, 4
la $a0, newline
syscall


li $v0, 4
la $a0, newline
syscall


#MENU
li $v0, 4
la $a0, menu_prompt
syscall

li $v0, 4
la $a0, newline
syscall


li $v0, 4
la $a0, newline
syscall


li $v0, 4
la $a0, e_one
syscall

li $v0, 4
la $a0, e_two
syscall

li $v0, 4
la $a0, e_three
syscall

li $v0, 4
la $a0, newline
syscall

li $v0, 4
la $a0, e_prompt
syscall

#Receiving input for branching
li $v0, 5
syscall
move $t0, $v0


#Branching
beq $t0, 1, set_personal
beq $t0, 2, set_corporate
beq $t0, 3, set_social
beq $t0, 4, exit_program
j main                


set_personal:
li $v0, 4
la $a0, men_one     # Displays:"You are in menu one: Personal Package!
syscall
li $s0, 15000       
j credit_logic      

set_corporate:
li $v0, 4
la $a0, men_two     # Displays "You are in menu two: Corporate Package!
syscall
li $s0, 30000 
j credit_logic	

set_social:
li $v0, 4
la $a0, men_three   # Displays "You are in menu three: Social Package!
syscall
li $s0, 50000       
j credit_logic      

#####################################

#Guarantee fee and credit fee calculations 
credit_logic:
# $t2 contains the credit score number from your previous input
#$s0 contains the package price (15k, 30k, or 50k)

lw $s1, base_guarantee   
lw $t3, service_fee

li $v0, 4
la $a0, guarantee_msg
syscall

li $v0, 4
la $a0, newline
syscall

li $v0, 4
la $a0, service_msg
syscall

li $v0, 4
la $a0, newline
syscall

    

# Thresholds for credit scores
bge $t2, 750, great_credit   # 750+ is Great
bge $t2, 650, good_credit    # 650-749 is Good
bge $t2, 550, okay_credit    # 550-649 is Okay
j bad_credit_action          # Below 550 is Bad

great_credit:
# 20% off means you pay 80% of the fee
mul $s1, $s1, 80
div $s1, $s1, 100
j calculate_final

good_credit:
mul $s1, $s1, 85 #15% of , you pay 85%
div $s1, $s1, 100
j calculate_final

okay_credit:
mul $s1, $s1, 93  #7% off you pay 93 %
div $s1, $s1, 100
j calculate_final

bad_credit_action:
li $v0, 4
la $a0, badcredit_msg
syscall
j exit_program

calculate_final:
# Final Total = Package ($s0) + Service ($t3) + Discounted Guarantee ($s1)

add $t4, $s0, $t3        # Package + Service
add $t4, $t4, $s1        # + Guarantee

####################################
    
#Printing the total

li $v0, 4
la $a0, total_price
syscall
    
li $v0, 1
move $a0, $t4            
syscall
j exit_program


#Exiting Program 
exit_program:
li $v0, 10
syscall