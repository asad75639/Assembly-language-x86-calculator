#include <iostream>
using namespace std;

int calculate(int a, int b, char op)
{
    int result = 0;

    __asm
    {
        mov eax, a
        mov ebx, b
        mov cl, op

        cmp cl, '+'
        je do_add

        cmp cl, '-'
        je do_sub

        cmp cl, '*'
        je do_mul

        cmp cl, '/'
        je do_div

        jmp invalid

        do_add :
        add eax, ebx
            jmp done

            do_sub :
        sub eax, ebx
            jmp done

            do_mul :
        imul eax, ebx
            jmp done

            do_div :
        cdq
            idiv ebx
            jmp done

            invalid :
        mov eax, 0

            done :
            mov result, eax
    }

    return result;
}

int main()
{
    int a, b, result;
    char op;

    while (true)
    {
        cout << "\nEnter operator (+, -, *, /) or x to exit: ";
        cin >> op;

        if (op == 'x' || op == 'X')
        {
            cout << "Calculator closed.\n";
            break;
        }

        cout << "Enter 1st number: ";
        cin >> a;

        cout << "Enter 2nd number: ";
        cin >> b;

        if (op == '/' && b == 0)
        {
            cout << "Division by zero!\n";
            continue;
        }

        result = calculate(a, b, op);
        cout << "Result = " << result << endl;
    }

    return 0;
}