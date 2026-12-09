#!/bin/perl
#      $arr[0]=<STDIN>;
#      chomp($arr[0]);
#      print "You entered: $arr[0]\n";

print "\nEnter drei nummer:\n";
chomp($arr[0]=<STDIN>);
chomp($arr[1]=<STDIN>);
chomp($arr[2]=<STDIN>);
print "\nSum = $($arr[0]+$arr[1]+$arr[2])\n";
print "\nAvg = $(($arr[0]+$arr[1]+$arr[2])/3)\n";
