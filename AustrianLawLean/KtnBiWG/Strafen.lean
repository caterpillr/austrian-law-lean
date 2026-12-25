import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Bienenwirtschaftsgesetz (K-BiWG): Bienenrassen, Strafen und Übergangsstraffreiheit (§ 11, § 17, § 19 Abs 6)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 25. Dezember 2026, CC BY 4.0. Kärntner Bienenwirtschaftsgesetz (Gesetzesnummer
`20000208`, LGBl.Nr. 63/2007). Dokumentnummern: § 11 `LKT40005224`, § 17 `LKT40009221`, § 19 `LKT40019657`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 11 Abs 1:** „Die Haltung, Wanderung und Zucht von Bienen, die nicht der Rasse "Carnica" (Apis mellifera carnica)
  angehören, bedürfen der Bewilligung der Landesregierung.“
* **§ 17 Abs 1:** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu
  5000 Euro zu bestrafen. Der Versuch ist strafbar.“
* **§ 17 Abs 2:** „Eine Verwaltungsübertretung nach Abs. 1 liegt nicht vor, wenn die Tat nach anderen
  Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist.“
* **§ 17 Abs 3:** „Ersatzfreiheitsstrafen für den Fall der Uneinbringlichkeit der Geldstrafe werden nicht verhängt.“

## Rechtsprechung

VwGH 4. 2. 2025, Ra 2024/07/0145 (RIS-Rechtssatz zu §§ 11 Abs 1 und 17 Abs 1 lit f): Für die Strafbarkeit genügt die
Beurteilung, dass die Bienen nicht der Rasse Carnica angehören; nach dem Rechtssatz »ist die konkrete Feststellung, welcher
(anderen) Rasse diese Bienen allenfalls angehören, nicht erforderlich«. VwGH 8. 10. 2020, Ra 2020/07/0002: Die Zugehörigkeit zur
Rasse ist nach den zur Tatzeit maßgeblichen Kriterien der Fachleute festzustellen.

LVwG Kärnten 26. 9. 2017, KLVwG-2265/17/2016 (ECLI:AT:LVWGKA:2017:KLVwG.2265.17.2016): Die Buckfast-Biene ist als Produkt
bewusster Einkreuzungen »keinesfalls als Bienenrasse im Sinne des K-BiWG« anzusehen (ECLI:AT:LVWGKA:2017:KLVwG.2265.17.2016);
die Bewilligung nach § 11 Abs 2 wurde abgewiesen. Der VwGH hat die Revision zurückgewiesen (14. 12. 2017, Ra 2017/07/0127).
`bewilligbar` rechnet `eineRasse` als Eingabe; wer Buckfast hält, gibt `false` ein.

Ebenso zum Kärntner Recht: LVwG Kärnten 26. 9. 2016, KLVwG-749/2/2016 (Absehen von der Strafe nach § 19 Abs 6 Satz 1,
nicht modelliert). Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘, ‚Bienenrasse‘, ‚Bienenwirtschaftsgesetz‘ und ‚Buckfast‘.

**Annahmen (Lesarten):** (1) Ob ein Volk der Rasse Carnica angehört und ob eine andere Strafbestimmung strenger ist, stellt der
Aufrufer fest. (2) Die Voraussetzungen des § 11 Abs 2 lit a bis d sind kumulativ; lit. b bis d sind Wertungen. (3) Bei der
Straffreiheit des § 19 Abs 6 Satz 2 müssen die drei Bedingungen lit. a bis c alle erfüllt sein. (4) ‚Innerhalb von fünf Jahren … von einer Bestrafung abzusehen‘ bezieht das Modell auf
den Tattag; nach der Gegenlesart zählt der Tag der Bestrafung. Ob der fünfte Jahrestag (1. Jänner 2013) noch
dazugehört, ist offen.

## Geltungsbeginn

§ 17 (`LKT40009221`) gilt seit 1. Jänner 2014 (davor schloss Abs 2 auch gerichtlich strafbare Taten aus; nicht modelliert, für
frühere Tage `none`). § 11 gilt seit 1. Jänner 2008; § 19 Abs 6 betrifft die ersten fünf Jahre nach dem 1. Jänner 2008.

## Nicht modelliert

Die Bewilligungsbedingungen (§ 11 Abs 3 bis 5), die Straftatbestände des § 17 Abs 1 lit. a bis j im Einzelnen (Eingabe: ob ein
Tatbestand erfüllt ist), § 18 (Herstellung), § 19 Abs 5 (Anzeige; nur für die Straffreiheit benutzt), § 19 Abs 6 Satz 1 (Straffreiheit während des
Bewilligungs- und Herstellungsverfahrens) und die allgemeine Subsidiarität zum gerichtlichen Strafrecht nach dem VStG.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 11, 17, 19 K-BiWG, VwGH Ra 2024/07/0145 | `ktn_strafrahmen`, `ktn_bastardisierung_straffrei`

namespace AustrianLawLean.KtnBiWG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn der modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2014, 1, 1⟩

/-- § 11 Abs 1: Braucht die Haltung, Wanderung oder Zucht eine Bewilligung? Sobald das Volk nicht der Rasse Carnica angehört;
welcher Rasse es sonst angehört, ist dafür gleich (VwGH Ra 2024/07/0145). -/
def bewilligungNoetig (carnica : Bool) : Bool := !carnica

/-- § 11 Abs 2: Die Bewilligung darf nur erteilt werden, wenn alle vier Voraussetzungen vorliegen. `eineRasse`: lit. a; die
übrigen sind Wertungen (lit. b Aggression, lit. c Nutzen und Bestäubung, lit. d Carnica nicht gefährdet). -/
def bewilligbar (eineRasse : Bool) (keineAggression nutzenGewahrt carnicaNichtGefaehrdet : Wertung) : Wertung :=
  (Wertung.ofBool eineRasse).und (keineAggression.und (nutzenGewahrt.und carnicaNichtGefaehrdet))

/-- Der Strafrahmen des § 17. -/
structure Rahmen where
  hoechstEuro : Nat
  ersatzfreiheitsstrafe : Bool
  deriving DecidableEq, Repr

/-- § 17 Abs 1 bis 3: `tatbestandErfuellt`: einer der Fälle der lit. a bis j; `strengereStrafe`: eine andere
Verwaltungsstrafbestimmung droht eine strengere Strafe an (Abs 2). `none`, wenn keine Übertretung nach diesem Gesetz vorliegt
oder die Tat vor 2014 liegt. -/
def strafrahmen (tattag : Datum) (tatbestandErfuellt strengereStrafe : Bool) (_versuch : Bool) : Option Rahmen :=
  if le geltungsbeginn tattag && tatbestandErfuellt && !strengereStrafe then some ⟨5000, false⟩ else none

/-- § 19 Abs 6 Satz 2: Ist von einer Bestrafung nach § 11 Abs 1 abzusehen (Bastardisierung vor dem 1. Jänner 2008, Tat innerhalb
von fünf Jahren danach, Lesart im Kopf), wenn lit. a, b und c vorliegen? Am 1. Jänner 2013, dem fünften Jahrestag, `offen`.
`nein` heißt nur, dass dieser Satz nicht greift. -/
def straffreiBastardisierung (tattag : Datum) (vorInkrafttreten wederGrobFahrlaessig anzeigeBinnenWoche
    bewilligtOderErfuellt : Bool) : Wertung :=
  if !(le ⟨2008, 1, 1⟩ tattag && vorInkrafttreten && wederGrobFahrlaessig && anzeigeBinnenWoche && bewilligtOderErfuellt) then .nein
  else if lt tattag ⟨2013, 1, 1⟩ then .ja
  else if tattag = ⟨2013, 1, 1⟩ then .offen
  else .nein

/-- § 17: 5 000 Euro ohne Ersatzfreiheitsstrafe, auch im Versuch; verdrängt durch strengere Strafdrohungen. -/
theorem ktn_strafrahmen :
    strafrahmen ⟨2027, 1, 1⟩ true false false = some ⟨5000, false⟩ ∧ strafrahmen ⟨2027, 1, 1⟩ true false true = some ⟨5000, false⟩ ∧
    strafrahmen ⟨2027, 1, 1⟩ true true false = none ∧ strafrahmen ⟨2027, 1, 1⟩ false false false = none ∧
    strafrahmen ⟨2013, 12, 31⟩ true false false = none := by decide

/-- § 11: Nur Carnica braucht keine Bewilligung; die Bewilligung scheitert an jeder verneinten Voraussetzung und bleibt bei
offener Wertung offen. -/
theorem ktn_rassen_bewilligung :
    bewilligungNoetig true = false ∧ bewilligungNoetig false = true ∧
    bewilligbar true .ja .ja .ja = .ja ∧ bewilligbar false .ja .ja .ja = .nein ∧ bewilligbar true .nein .offen .ja = .nein ∧
    bewilligbar true .offen .ja .ja = .offen := by decide

/-- § 19 Abs 6: Die Straffreiheit endet fünf Jahre nach dem Inkrafttreten (am Jahrestag offen), und jede Bedingung ist nötig. -/
theorem ktn_bastardisierung_straffrei :
    straffreiBastardisierung ⟨2012, 12, 31⟩ true true true true = .ja ∧
    straffreiBastardisierung ⟨2013, 1, 1⟩ true true true true = .offen ∧
    straffreiBastardisierung ⟨2013, 1, 2⟩ true true true true = .nein ∧
    straffreiBastardisierung ⟨2007, 12, 31⟩ true true true true = .nein ∧
    straffreiBastardisierung ⟨2009, 1, 1⟩ false true true true = .nein ∧
    straffreiBastardisierung ⟨2009, 1, 1⟩ true false true true = .nein ∧
    straffreiBastardisierung ⟨2009, 1, 1⟩ true true false true = .nein ∧
    straffreiBastardisierung ⟨2009, 1, 1⟩ true true true false = .nein := by decide

end AustrianLawLean.KtnBiWG.Strafen
