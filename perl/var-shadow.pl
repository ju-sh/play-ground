$pi = 3.14;

print "Pi is $pi\n";
{
  print "Inside block\n";

  $pi = 3.1415;
  print "Inner Pi is $pi\n";
  print "Outer pi is $::pi\n";

  my $pi = 3.141592;
  print "Inner Pi is $pi\n";
  print "Outer pi is $::pi\n";

  print "Leaving block\n";
}
print "Pi is $pi\n";
