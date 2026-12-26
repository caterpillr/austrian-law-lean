/-!
# Nationalparks: gemeinsame Begriffe für Besucherregeln

Die Module je Nationalpark sagen für sechs Themen und zwei Zonen, was das Landesgesetz (und, wo genannt, die Verordnung)
dazu sagt. Ein Wert beschreibt den Wortlaut, nicht die Rechtslage insgesamt: ‚keine eigene Regel gefunden‘ heißt nur, dass die
gelesenen Bestimmungen das Thema nicht nennen, nicht, dass es erlaubt ist. Wo ein allgemeines Verbot (Forstgesetz,
Naturschutzgesetz) greift, nennt der Wert es mit.

Die Zonen heißen je Gesetz verschieden: ‚Kernzone‘ oder ‚Naturzone‘ (Wert `kern`), ‚Außenzone‘ oder ‚Bewahrungszone‘
(Wert `aussen`). Wo ein Gesetz keine Zonen für eine Regel unterscheidet, sind beide Werte gleich.

Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Nationalparks

/-- Die sechs Besucherfragen. -/
inductive Thema
  | wege
  | hund
  | zelten
  | feuer
  | pflanzen
  | rad
  deriving DecidableEq, Repr

/-- Kern- oder Naturzone gegenüber Außen- oder Bewahrungszone. -/
inductive Zone
  | kern
  | aussen
  deriving DecidableEq, Repr

/-- Was die gelesenen Bestimmungen zum Thema sagen. Die Wortfassung auf der Seite steht in
    `verify/test_uebersicht_schutzgebiete.py`. -/
inductive Wert
  /-- Betreten und Aufenthalt verboten. -/
  | betretenVerboten
  /-- Betreten grundsätzlich nur auf markierten Wegen. -/
  | nurMarkierteWege
  /-- Besucher dürfen die für sie bestimmten Wege begehen. -/
  | nurBesucherwege
  /-- Nur auf gekennzeichneten Wegen. -/
  | nurGekennzeichnet
  /-- Besucher dürfen das Gebiet zur Erholung betreten. -/
  | betretenErlaubt
  /-- Herkömmliches Wandern fällt nicht unter das Gesetz. -/
  | wandernNichtErfasst
  /-- Wandern nach dem Plan zur Besucherlenkung zulässig. -/
  | wandernNachPlan
  /-- Wandern gestattet. -/
  | wandernGestattet
  /-- Hunde an der Leine. -/
  | leine
  /-- Hunde nicht frei laufen lassen. -/
  | nichtFreilaufend
  /-- Außerhalb bewilligter Plätze verboten. -/
  | ausserhalbPlaetze
  /-- Außerhalb von Campingplätzen nur mit Bewilligung. -/
  | nurMitBewilligung
  /-- Nur auf vorgesehenen und gekennzeichneten Plätzen. -/
  | nurVorgesehen
  /-- Feuer nur auf bewilligten Feuerstellen. -/
  | nurFeuerstellen
  /-- Feuerstellen nur im Einvernehmen mit der Nationalparkgesellschaft. -/
  | feuerstellenEinvernehmen
  /-- Verboten. -/
  | verboten
  /-- Jeder Eingriff verboten. -/
  | jederEingriff
  /-- Das Thema ist nicht genannt, jeder Eingriff ist aber verboten. -/
  | nichtGenanntEingriff
  /-- Verboten sind erhebliche oder nachhaltige Beeinträchtigungen und erhebliche Lärmentwicklung. -/
  | erheblich
  /-- Verboten ist, was die Ziele der Zone gefährdet. -/
  | gefaehrdend
  /-- Verboten ist, was den Zielen widerspricht. -/
  | zielwidrig
  /-- Mutwilliges Beschädigen verboten. -/
  | mutwillig
  /-- Verboten, außer Pilze und Beeren für den Eigenbedarf. -/
  | verbotenAusserEigenbedarf
  /-- Pilze und Beeren sammeln gestattet, sonst verboten, was den Zielen widerspricht. -/
  | pilzeBeeren
  /-- In der Alpinregion auch mit Fahrrädern nur auf Straßen und Wegen. -/
  | alpinNurStrassen
  /-- Abseits von Straßen und Radwegen verboten. -/
  | nichtAbseits
  /-- Nur auf dafür bestimmten Fahrwegen. -/
  | nurFahrwege
  /-- Fahrzeuge verboten. -/
  | fahrzeugeVerboten
  /-- Das Gesetz gestattet das Fahren auch abseits von Straßen und Radwegen. -/
  | abseitsGestattet
  /-- Zelten und Lagern verboten (Landschaftsschutzverordnung, gilt nicht im ganzen Park). -/
  | zeltenLagernVerboten
  /-- Keine eigene Regel gefunden; im Wald braucht es die Zustimmung (§ 33 Abs 3 ForstG). -/
  | imWaldZustimmung
  /-- Keine eigene Regel gefunden; im Wald ist Feuer verboten (§ 40 Abs 1 ForstG). -/
  | imWaldFeuerVerbot
  /-- Keine eigene Regel gefunden; im Wald gilt das Forstgesetz (Pilzmenge, Bäume und Sträucher, § 174 Abs 3 ForstG). -/
  | imWaldSchonen
  /-- Keine eigene Regel gefunden; das Naturschutzgesetz schützt geschützte Arten weiter. -/
  | artenschutz
  /-- Geschützte Arten bleiben geschützt; wo das Gebiet auch Naturschutzgebiet ist, ist jeder Eingriff verboten. -/
  | artenschutzNsg
  /-- Keine eigene Regel gefunden; wo das Gebiet auch Naturschutzgebiet ist, nur auf bezeichneten Wegen. -/
  | nsgWege
  /-- Erhebliche oder nachhaltige Beeinträchtigung verboten; daneben gilt das Tiroler Campinggesetz. -/
  | erheblichUndCampingG
  /-- Die gelesenen Bestimmungen nennen das Thema nicht (auf der Seite: keine eigene Regel gefunden). -/
  | nichtGenannt
  deriving DecidableEq, Repr

end AustrianLawLean.Nationalparks
