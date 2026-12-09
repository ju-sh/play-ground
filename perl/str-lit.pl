# \t interpreted as tab
$s="Comp % \t a % \t la mode";
print("\n", $s);

# Literal \t
$s='Comp % \t a % \t la mode';
print("\n", $s);

# q, => interprets
$s=q,CompC  % t a % t la modeC$,;
print("\n", $s);

# q( => interprets too
$s=q(CompC  % t a % t la modeC$);
print("\n", $s);

# q* => interprets as well!
$s=q*CompC  % t a % t la modeC$*;
print("\n", $s);

print("\nvar is \$s");
