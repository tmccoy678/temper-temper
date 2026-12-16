function names = orderNames(order)
%ORDERNAMES Convert numeric rotor order to historical names.
s = temper.spec();
names = string({s.rotors(order).name});
end
