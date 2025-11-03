.model small
.stack 100
.data

	logo1 db 13,10,13,10,	"      _______.     ___      .___  ___.  __     _______.         __$"
	logo2 db 13,10,		"     /       |    /   \     |   \/   | (_ )   /       |       // ''--.._$"
	logo3 db 13,10,		"    |   (----`   /  ^  \    |  \  /  |  |/   |   (----`      ||  (_)  _ '-._$"
	logo4 db 13,10,		"     \   \      /  /_\  \   |  |\/|  |        \   \          ||    _ (_)    '-.$"
	logo5 db 13,10,		" .----)   |    /  _____  \  |  |  |  |    .----)   |         ||   (_)   __..-'$"
	logo6 db 13,10,		" |_______/    /__/     \__\ |__|  |__|    |_______/           \\__..--'$"
	space db "        $"

	line db 13,10,30 dup('-'),'$'
   	option1 db 13,10,'1.Pizza ordering $'
    	option2 db 13,10,'2.Reporting $'
	option3 db 13,10,'3.Exit $'
   	askoption db 13,10,13,10,'Please enter the page you want to go. (1/2/3) : $'
    	invalidMsg db 13,10,'Invalid option. Please try again. $'
	exitMessage db 13,10, "Exit now...$"
	askContinue db 13,10,13,10,"Please press any key to main page... $"

	newline db 13,10,'$'
	menu1 db 13,10,13,10,13,10,"Set1-HAWAII CHICKEN + COKECOLA   RM45.00           $"
  	menu2 db 13,10,"Set2-VEGGIE DELIGHT + RIBENA     RM36.00           $"
   	menu3 db 13,10,"Set3-PEPPERONI PASSION + SPRITE  RM40.00           $"
   	menu4 db 13,10,"Set4-BBQ BEEF + 7UP              RM42.00           $"
   	menu5 db 13,10,"Set5-FARMHOUSE YUM + PEPSI       RM38.00           $"

	msg1 db 13,10,13,10,"Hi, welcome to Sam's Pizza Restaurant! $"
	askPizza db 13,10,13,10, "What set of pizza do you want? Enter the number $"
	msg2 db 13,10,13,10, "Total price is RM$"
	msg3 db 13,10,13,10,"Any item to add ? type 1/2/3/4/5 for add pizza and 0 to see the total price: $"
	msg4 db 13,10, "Your pizza is added. $"
	decimal db ".00$"
	msg6 db 13,10,13,10, "Invalid input, please enter again $"
	pizza db ?     ; user input what pizza they want
	total dw 0
	price1 dw 0045
	price2 dw 0036
	price3 dw 0040
	price4 dw 0042
	price5 dw 0038
	continue db ?
	confirmation db 13,10,13,10,"Do you confirm your order? (Yes = y , No = n) : $"
	goMenu db 13,10, "Go back to menu...$"

	ten dw 10
	quantity1 dw ?
	quantity2 dw ?
	quantity3 dw ?
	quantity4 dw ?
	quantity5 dw ?
	rquantity1 dw ?
	rquantity2 dw ?
	rquantity3 dw ?
	rquantity4 dw ?
	rquantity5 dw ?
	tqpizza1 dw ?
	tqpizza2 dw ?
	tqpizza3 dw ?
	tqpizza4 dw ?
	tqpizza5 dw ?
	
    	continueMsg db 13,10,'Press any key to continue make your payment..$'
    	num db 4 dup(?)    ; Changed to db
    	ten1 db 10
    	inputMsg db 13,10,'Please enter the amount of cash: RM$'
    	inputMsg2 db 13,10,'Please enter the total of your order: RM$'
    	changeMsg db 13,10,'Your change is: RM$'
    	insufficientMsg db 13,10,'Insufficient funds!$',13,10,'Please enter again!Thanks you.',13,10,'$'

   	c1 dw ?
   	rmd dw ?
   	rmd1 dw ?
    	d1 db ?            
   	d2 db ?          
   	d3 db ?          
   	d4 db ?       

	stock1 dw 0200  ; Initial stock for each pizza
	stock2 dw 0200
	stock3 dw 0200
	stock4 dw 0200
    	stock5 dw 0200
	remain1 db 13,10,"The remaining stock of pizza 1 is: $"
	remain2 db 13,10,"The remaining stock of pizza 2 is: $"
	remain3 db 13,10,"The remaining stock of pizza 3 is: $"
	remain4 db 13,10,"The remaining stock of pizza 4 is: $"
	remain5 db 13,10,"The remaining stock of pizza 5 is: $"

	oosMsg db 13,10,"This pizza is out of stock.$"

	p1 db 13,10, "The total profit of set 1 today is RM$"
	p2 db 13,10, "The total profit of set 2 today is RM$"
	p3 db 13,10, "The total profit of set 3 today is RM$"
	p4 db 13,10,"The total profit of set 4 today is RM$"
	p5 db 13,10,"The total profit of set 5 today is RM$"

	;cost is profit
	p1Profit dw 0015	; fixed profit for only one pizza sold (1 pizza price-1 pizza cost)
	p2Profit dw 0016
	p3Profit dw 0010
	p4Profit dw 0008
	p5Profit dw 0013
	profit1 dw ?  	; profit after multiplication
	profit2 dw ?
	profit3 dw ?
	profit4 dw ?
	profit5 dw ?

	L1 db 13,10,"Please enter the username : $"
	L2 db 13,10,"Please enter the password : $"
	msg_success db 13,10,"Login successful! $"
	msg_failure db 13,10,"Login failed.","        Press'1'to try again and OTHER KEY to back to main page:$"
	correct_username db "admin$"
	correct_password db "password123$"
	User_name db 6,?,6 dup('$')
	password db 12,?,12 dup('$')

	hline db 13,10,69 dup ('-'),'$'
	msg10 db 13,10,"                             Receipt                         $"
   	address db 13,10,"                           SAM'S PIZZA                           ",13,10,"                      Jalan Genting Kelang,                   ",13,10,"                  Setapak, 53300 Kuala Lumpur.                ","$"
	header db 13,10," SET OF PIZZA IN MENU            PRICE         QUANTITY    AMOUNT(RM)$"
	msg16 db 13,10,"                                                      Total: RM$"
	thank db 13,10,"                    	 Thank you !!!                     $"
	date db 13,10,'          DATE:$'
	time db 'TIME:$'
	colon db ":$"

.code
main proc

start:
	mov ax,@data
	mov ds,ax

	call displayLogo

;===============================================
	mov ah,09h
	lea dx,newline
	int 21h

    	mov ah, 09h
    	lea dx, msg1
   	int 21h
	
    	mov ah, 09h
    	lea dx, line
   	int 21h
	
	;print option 1
    	mov ah, 09h
    	lea dx, option1
    	int 21h

	;print option 2
    	mov ah, 09h
    	lea dx, option2
    	int 21h

	;print option 3
    	mov ah, 09h
    	lea dx, option3
    	int 21h

	; print message to ask user to input
    	mov ah, 09h
    	lea dx, askoption
    	int 21h

; let user to input their option
    	mov ah, 01h
    	int 21h

    	cmp al, '1'
    	je order_option
    	cmp al, '2'
    	je report_option
	cmp al,'3'
	je exit_process

    	;------------------- Invalid option
    	mov ah, 09h
    	lea dx, invalidMsg
    	int 21h
    	jmp start

order_option:
	mov total,0
	mov rquantity2,0
	mov rquantity3,0
	mov rquantity4,0
	mov rquantity5,0
	mov rquantity1,0		
	mov quantity2,0
	mov quantity3,0
	mov quantity4,0
	mov quantity5,0
	call display_menu
	
	jmp pizzaAsking

report_option:
	
	call login
    	jmp pizzaRemain

exit_process:
	call login

	mov ah,09h
	lea dx,exitMessage
	int 21h

	jmp exit

;======================================
	

pizzaAsking:

	; Display message asking user to choose set of pizza
	mov ah, 09h    
	lea dx,askPizza
	int 21h
	mov pizza,0

	; Get user input and store it in 'pizza'
	mov ah,01h
	int 21h
	mov pizza, al
	jmp pizza1

pizza1:
	; compare is it pizza1 or not
	cmp pizza, '1'   ; compare is it pizza1, 2, or 3
	jne pizza2
	
	;---------- code for pizza1

; 	check it is out of stock
	cmp stock1, 0000
	je skip

	mov bx, price1
	inc quantity1
	inc rquantity1
	;ask confirmation
	jmp confirm_order
skip:
	jmp outofstock
pizza2:
	;compare for pizza2
	cmp pizza, '2'
	jne pizza3

	;---------------code for pizza2

	; check it is out of stock
	cmp stock2, 0000
	je outofstock

	mov bx,price2
	inc rquantity2
	inc quantity2
	jmp confirm_order

pizza3:

	;compare for pizza3
	cmp pizza, '3'
	jne pizza4	

	;-------------code for pizza3

	; check it is out of stock
	cmp stock3, 0000
	je outofstock

	mov bx, price3
	inc rquantity3
	inc quantity3
	jmp confirm_order

pizza4:
	;compare for pizza3
	cmp pizza, '4'
	jne pizza5	;

	;-------------code for pizza4

	; check it is out of stock
	cmp stock4, 0000
	je outofstock
	mov bx, price4
	inc rquantity4
	inc quantity4
	jmp confirm_order

pizza5:
	;compare for pizza3
	cmp pizza, '5'
	jne invalid	; jump to invalid if user's input is not 1,2, or 3

	;-------------code for pizza5

	; check it is out of stock
	cmp stock5, 0000
	je outofstock

	mov bx, price5
	inc rquantity5
	inc quantity5
	jmp confirm_order

invalid:
	mov ah,09h
	lea dx,msg6
	int 21h

	jmp pizzaAsking

outofstock:
	mov ah,09h
	lea dx,oosMsg
	int 21h
	
	jmp pizzaAsking

confirm_order:

	; print string ask customer to confirm order
	mov ah,09h
	lea dx,confirmation
	int 21h

	mov ah,01h
	int 21h
	mov continue,al

	cmp continue,'y'
	je addedItem

	cmp continue,'n'
	je isNot
	
;---------------------------for invalid input
	mov ah,09h
	lea dx,msg6
	int 21h

	jmp confirm_order
isNot:
	; clear the total before go back to menu
	mov bx,0

	mov quantity1,0
	mov quantity2,0
	mov quantity3,0
	mov quantity4,0
	mov quantity5,0

	cmp pizza,'1'
	je minuspizza1

	cmp pizza,'2'
	je minuspizza2

	cmp pizza,'3'
	je minuspizza3

	cmp pizza,'4'
	je minuspizza4

	cmp pizza,'5'
	je minuspizza5

	jmp add_on

minuspizza1:
	dec rquantity1
	jmp add_on

minuspizza2:
	dec rquantity2
	jmp add_on

minuspizza3:
	dec rquantity3
	jmp add_on

minuspizza4:
	dec rquantity4
	jmp add_on

minuspizza5:
	dec rquantity5
	jmp add_on

addedItem:
	
	add total,bx
	mov ax,quantity1
	add tqpizza1,ax

	mov ax,quantity2
	add tqpizza2,ax

	mov ax,quantity3
	add tqpizza3,ax

	mov ax,quantity4
	add tqpizza4,ax

	mov ax,quantity5
	add tqpizza5,ax
	
	call update_stock

	; print "your pizza is added"
	mov ah,09h
	lea dx,msg4
	int 21h

	jmp add_on

add_on:
	mov pizza,0
	
	mov quantity1,0		
	mov quantity2,0
	mov quantity3,0
	mov quantity4,0
	mov quantity5,0

	call display_menu

	; pritnt "any item to add?"
	mov ah,09h
	lea dx,msg3
	int 21h

	mov ah,01h
	int 21h
	mov pizza, al

	cmp pizza, '0'  ; if user want to see the total price
	je prepareTotal      ; jump to result and exit

	; check the input whether in range 1-5
	cmp pizza, "1"
	jb invalid2

	cmp pizza, "5"
	ja invalid2

	; input within 1-5
	jmp goPizza1

goPizza1:
	jmp pizza1

invalid2:
	mov ah,09h
	lea dx,msg6	; "invalid input"
	int 21h
	
	jmp add_on

prepareTotal:
	mov ax,total
	mov cx,4
	jmp procTotal

procTotal:
	mov dx,0
	div ten
	push dx
	loop procTotal

	;show string for total price
	mov ah,09h
	lea dx,msg2
	int 21h
	
	mov cx,4
result:
	pop dx
	mov ah,02h
	mov dh,0
	add dl,30h
	int 21h
	loop result
	

	call decPoint
    	mov ah, 09h
    	lea dx, continueMsg
    	int 21h

    	mov ah,01h
    	int 21h

entercash:
    	;Input first number
    	mov ah, 09h
    	lea dx, inputMsg
    	int 21h
    
    	lea di, num
    	mov cx, 4
read_loop:
    	mov ah, 01h
    	int 21h
    	sub al, '0'
    	mov [di], al
    	inc di
    	loop read_loop

convert1:
    	; Convert to value
    	mov cx, 4
    	mov si, 3
    	mov bx, 1
    	mov c1, 0       ; Initialize c2

adddigit:
    	mov ah, 0
    	mov al, num[si] ; Changed to al
    	mul bx
    	add c1, ax
    	mov ax, bx
    	mul ten
    	mov bx, ax
    	dec si
    	loop adddigit


    	; Perform subtraction
    	mov ax, c1
    	sub ax, total
    	js error
    	jns correct

error:

    	mov ah,09h
    	lea dx,insufficientMsg
    	int 21h

    	jmp entercash

correct:
	mov ah,09h
	lea dx,changeMsg
	int 21h
	mov ax,c1
	sub ax,total
	call display_number

	call decPoint
	int 21h
	call receipt
	mov ah,09h
	lea dx,askContinue
	int 21h

	mov ah,01h
	int 21h
	jmp start

pizzaRemain:
	mov ah,09h	;newline before print the first remaining
	lea dx,newline
	int 21h

    	rpizza1:
	mov ah, 09h
    	lea dx, remain1
    	int 21h
    	mov ax, stock1

	cmp stock1,1
	jae rpizza2
    	call oos

    	rpizza2:
	call display_number
      	mov ah, 09h
    	lea dx, remain2
    	int 21h
    	mov ax, stock2

	cmp stock2,1
	jae rpizza3
    	call oos

    	rpizza3:
	call display_number
      	mov ah, 09h
    	lea dx, remain3
    	int 21h
    	mov ax, stock3

	cmp stock3,1
	jae rpizza4
	call oos
    	

    	rpizza4:
	call display_number
	mov ah, 09h
    	lea dx, remain4
    	int 21h
    	mov ax, stock4

	cmp stock4,1
	jae rpizza5
	call oos

    	rpizza5:
	call display_number
       	mov ah, 09h
    	lea dx, remain5
    	int 21h
    	mov ax, stock5

	cmp stock5,1
	jae reportProfit
    	

    call oos
	jmp a1




reportProfit:
	call display_number
	a1:
	mov ah,09h
	lea dx,newline
	int 21h

	mov ah, 09h
	lea dx,p1
	int 21h

	;profit for pizza1
	mov ax,p1Profit
	mul tqpizza1
	mov profit1,ax
	mov ax,profit1
	call display_number

	mov ah, 09h
	lea dx,p2
	int 21h

	;profit for pizza2
	mov ax,p2Profit
	mul tqpizza2
	mov profit2,ax
	mov ax,profit2
	call display_number

	mov ah, 09h
	lea dx,p3
	int 21h

	;profit for pizza3
	mov ax,p3Profit
	mul tqpizza3
	mov profit3,ax
	mov ax,profit3
	call display_number

	mov ah, 09h
	lea dx,p4
	int 21h

	;profit for pizza4
	mov ax,p4Profit
	mul tqpizza4
	mov profit4,ax
	mov ax,profit4
	call display_number

	mov ah, 09h
	lea dx,p5
	int 21h

	;profit for pizza5
	mov ax,p5Profit
	mul tqpizza5
	mov profit5,ax
	mov ax,profit5
	call display_number

	; ask user enter any key to continue
	mov ah, 09h
  	lea dx, askContinue
   	int 21h

	mov ah,01h
	int 21h
    
	jmp start ; let it jmp to start to skip oos message if all stocks are fine

exit:
	mov ah,4ch
	int 21h

main endp

displayLogo proc

	mov ah,09h
	lea dx,logo1
	int 21h

	mov ah,09h
	lea dx,logo2
	int 21h

	mov ah,09h
	lea dx,logo3
	int 21h

	mov ah,09h
	lea dx,logo4
	int 21h

	mov ah,09h
	lea dx,logo5
	int 21h

	mov ah,09h
	lea dx,logo6
	int 21h
	ret 		; return

displayLogo endp

display_menu proc
	mov ah,09h
	lea dx,menu1
	int 21h

	mov ah,09h
	lea dx,menu2
	int 21h

	mov ah,09h
	lea dx,menu3
	int 21h

	mov ah,09h
	lea dx,menu4
	int 21h

	mov ah,09h
	lea dx,menu5
	int 21h

	ret
	display_menu endp

oos proc
    	mov ah, 09h
    	lea dx, oosMsg
    	int 21h
    	ret
	oos endp

update_stock proc

    	; Pizza 1
	mov ax, 0200	; initialize the pizza intial stock
    	sub ax, tqpizza1
    	mov stock1, ax

    	; Pizza 2
    	mov ax, 0200     ; Reset AX to initial stock
    	sub ax, tqpizza2
    	mov stock2, ax

    	; Pizza 3
    	mov ax, 0200     ; Reset AX to initial stock
    	sub ax, tqpizza3
    	mov stock3, ax

    	; Pizza 4
    	mov ax, 0200    ; Reset AX to initial stock
    	sub ax, tqpizza4
    	mov stock4, ax

    	; Pizza 5
    	mov ax, 0002     ; Reset AX to initial stock
    	sub ax, tqpizza5
    	mov stock5, ax
	
	ret

update_stock endp
	
display_number proc
	; Divide by 100
    	xor dx,dx    ; Clear dx before division
    	mov bx, 100
    	div bx
    	mov rmd, ax	; result for division
    	mov rmd1, dx	; remainder for division

    	; Divide quotient by 10
    	xor dx,dx     ; Clear dx before division
    	mov bx, 10
    	mov ax, rmd
    	div bx
    	mov d1, al      ; Store in al (byte)
    	mov d2, dl      ; Store in dl (byte)

    	; Divide remainder by 10
    	xor dx,dx      ; Clear dx before division
    	mov bx, 10
    	mov ax, rmd1
    	div bx

    	mov d3, al      ; Store in al (byte)
    	mov d4, dl      ; Store in dl (byte)

    	; Convert to ASCII
    	add d1, 30h
    	add d2, 30h
    	add d3, 30h
    	add d4, 30h
	
	;display remaining first digit (thousand)
    	mov ah, 02h     ; Changed to 02h for character output
    	mov dl, d1      ; Load character into dl
    	int 21h

	;display second digit
    	mov ah, 02h
    	mov dl, d2
    	int 21h
	
	;display third digit
    	mov ah, 02h
    	mov dl, d3
    	int 21h

	;display fourth digit
    	mov ah, 02h
    	mov dl, d4
    	int 21h
    	ret

display_number endp

login proc
	;prompt user enter the user name
	mov ah,09h
	lea dx,L1
	int 21h

	;read the user name
	mov ah,0AH
	lea dx,User_name
	int 21h

	;compare username
	mov al,User_name[1]
	cmp al,5
	jne login_failed
	lea si,correct_username
	lea di,User_name+2
	mov cx,4
	call compare_string

;prompt user enter the password
	mov ah,09h
	lea dx,L2
	int 21h

;read password
	mov ah,0AH
	lea dx,password
	int 21h

compare_password:
	mov al,password[1]
	cmp al,11
	jne login_failed
	lea si,correct_password
	lea di,password+2
	mov cx,11

	call compare_string

login_successful:
	mov ah,09h
	lea dx,msg_success
	int 21h

	call sound

	ret

login_failed:
	mov ah,09h
	lea dx,msg_failure
	int 21h
	
	mov ah,01h
	int 21h

	cmp al,'1'
	je login
	jmp start

login endp

compare_string proc

compare_loop:
	mov al,[si]
	mov bl,[di]
	cmp al,bl
	jne login_failed
	inc si
	inc di
	loop compare_loop
	ret

compare_string endp

receipt proc
    	mov ah,09h
    	lea dx,hline
    	int 21h
    
    	mov ah,09h
    	lea dx,msg10
    	int 21h
    
    	mov ah,09h
    	lea dx,hline
    	int 21h
    
    	mov ah,09h
    	lea dx,address
    	int 21h

	mov ah,09h
	lea dx,date
	int 21h

	call displaydate

    	mov ah,09h
	lea dx,space
	int 21h

	mov ah,09h
	lea dx,time
	int 21h

	call displaytime

    	mov ah,09h
    	lea dx,hline
    	int 21h
    
    	mov ah,09h
    	lea dx,header
    	int 21h

; Display ordered items
   	mov ah,09h
	lea dx,menu1
	int 21h

	mov ax,rquantity1
	call display_number
	mov ah,09h
	lea dx,space
	int 21h
	mov ax,0045
	mul rquantity1
	call display_number
	call decPoint


	mov ah,09h
	lea dx,menu2
	int 21h

	mov ax,rquantity2
	call display_number
	mov ah,09h
	lea dx,space
	int 21h
	mov ax,0036
	mul rquantity2
	call display_number
	call decPoint

	mov ah,09h
	lea dx,menu3
	int 21h

	mov ax,rquantity3
	call display_number
	mov ah,09h
	lea dx,space
	int 21h
	mov ax,0040
	mul rquantity3
	call display_number
	call decPoint


	mov ah,09h
	lea dx,menu4
	int 21h

	mov ax,rquantity4
	call display_number
	mov ah,09h
	lea dx,space
	int 21h
	mov ax,0042
	mul rquantity4
	call display_number
	call decPoint

	mov ah,09h
	lea dx,menu5
	int 21h

	mov ax,rquantity5
	call display_number
	mov ah,09h
	lea dx,space
	int 21h
	mov ax,0038
	mul rquantity5
	call display_number
	call decPoint


    	; Display total
    	mov ah, 09h
    	lea dx, msg16
    	int 21h
	mov ax,total
	call display_number
	call decPoint
	
    
    	; Display thank you message
    	mov ah,09h
    	lea dx,hline
    	int 21h
    
    	mov ah,09h
    	lea dx,thank
    	int 21h
    
    	mov ah,09h
    	lea dx,hline
    	int 21h

   	 ret
receipt endp

decPoint proc

	mov ah,09h
	lea dx,decimal
	int 21h
	ret

decPoint endp

displaydate proc

day:
        mov ah,2ah    ;get the sys time date,ah time,ch
        int 21h

        mov al,dl     ;al for day, ah for month
        aam           ;ah al multiply
        mov bx,ax
        call dispd    

        mov ah,02h
        mov dl,'/'
        int 21h

month:
        mov ah,2ah
        int 21h

        mov al,dh
        aam
        mov bx,ax
        call dispd

        mov ah,02h
        mov dl,'/'
        int 21h

year:
        mov ah,2ah
        int 21h
        add cx,0f830h  ;represent 16bit data , get 16 bit value
        mov ax,cx
        aam
        mov bx,ax
        call dispd
	ret

displaydate endp

dispd proc

        mov dl,bh  ;month
        add dl,30h
        mov ah,02h
        int 21h

        mov dl,bl  ;day
        add dl,30h
        mov ah,02h
        int 21h
        ret
dispd endp

displaytime proc
  	; Get system time
    	mov ah, 2Ch
    	int 21h

    	; Display hours
    	mov al, ch
    	call display_time

    	; Display colon
    	mov ah, 09h
    	lea dx, colon
    	int 21h

    	; Display minutes
    	mov al, cl
    	call display_time

    	; Display colon
    	mov ah, 09h
    	lea dx, colon
    	int 21h

    	; Display seconds
    	mov al, dh
    	call display_time
	ret 
displaytime endp

display_time proc
    	aam
    	add ax, 3030h
    	mov dl, ah
    	mov dh, al
    	mov ah, 02h
    	int 21h
    	mov dl, dh
    	int 21h
    	ret
display_time endp

sound proc

	; Set frequency 
    	mov al,0b6h	;send 0b6h command into port 43h (timer chip) to set up channel for PC speaker
    	out 43h,al

    	mov ax,1600    ; set 1000 is the frequency (Hz)
    	out 42h,al	
    	mov al,ah
    	out 42h,al
    
    	; Turn speaker on
    	in al,61h	; read current state of port 61h (it control speaker)
    	or al,3
    	out 61h,al
    
    	; set how long want to play sound
    	mov cx,5000    ; Reduced from 0FFFFh to 5000 for a shorter sound

delay:
    	loop delay
    
    	; Turn speaker off
    	in al,61h 	; read port 61h
    	and al,0FCh	; turn off by setting bits
    	out 61h,al
	
	ret
sound endp

colour proc

display:
     	mov ah, 09h
     	mov cx, 24    ; 24 characters to change
     	int 10h      

     	mov ah, 09h
     	int 21h
	ret

colour endp

end main
