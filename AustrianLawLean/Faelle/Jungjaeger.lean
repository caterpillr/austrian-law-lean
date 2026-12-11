import AustrianLawLean.WaffG.Kategorien
import AustrianLawLean.WaffG.Verlaesslichkeit
import AustrianLawLean.WaffG.Dokumente
import AustrianLawLean.WaffG.Anzahl
import AustrianLawLean.WaffG.Registrierung

/-!
# Fall 6.8: Der junge Jäger und seine Waffenbesitzkarte

## Sachverhalt

Jonas ist 23 Jahre alt, österreichischer Staatsbürger und seit zwei Jahren Inhaber einer gültigen
Jagdkarte. Er will für die Jagd eine Repetierflinte kaufen und dafür eine Waffenbesitzkarte beantragen;
außerdem liebäugelt er mit einem halbautomatischen Jagdgewehr mit Zentralfeuerzündung und einem
Magazin für zwölf Patronen und mit einer Repetierbüchse. Vor zwei Jahren wurde er nach einer Rauferei
(Körperverletzung, eine vorsätzliche Tat unter Gewalt) zu drei Monaten Freiheitsstrafe verurteilt, bedingt
nachgesehen; widerrufen wurde die Nachsicht nicht, die Verurteilung ist nicht getilgt. Sonst ist er
unbescholten, nicht krank und hat keine Verwaltungsstrafen. Er möchte wissen: Welcher Kategorie gehören
die drei Waffen an? Ist er verlässlich? Hat er Anspruch auf die Waffenbesitzkarte, und wie viele Waffen
darf er besitzen? Muss die Repetierbüchse registriert werden, und wie lange muss er auf die Flinte warten?
Was wäre, wenn die Strafe unbedingt gewesen wäre oder sieben Monate betragen hätte? Und was, wenn er erst
22 wäre und keine Jagdkarte hätte?

## Was der Fall zeigt

Ein Waffenkauf berührt fünf Module: Kategorien (§§ 17 bis 19, 30 WaffG), Verlässlichkeit (§ 8, § 41a),
Waffenbesitzkarte und Rechtfertigung (§§ 20 bis 22), Anzahl (§ 23) und Registrierung samt Wartefrist
(§§ 33, 41f).

* **Drei Waffen, drei Kategorien:** Die Repetierflinte ist Kategorie B, das halbautomatische Gewehr mit
  zwölf Patronen Kategorie A (verboten nach § 17 Abs 1 Z 8; mit zehn Patronen wäre es Kategorie B), die
  Repetierbüchse Kategorie C (`jonas_kategorien`).
* **Bedingte Nachsicht rettet die Verlässlichkeit nicht automatisch, aber sie verhindert die Vermutung:**
  Drei Monate Freiheitsstrafe wegen einer Gewalttat überschreiten die Schwelle des § 8 Abs 3 Z 1 (mehr als
  zwei Monate); weil die Strafe aber bedingt nachgesehen und nicht länger als sechs Monate war und nicht
  widerrufen wurde, gilt Jonas nicht schon kraft Gesetzes als unverlässlich (§ 8 Abs 4 Satz 2). Dann
  entscheidet die Prognose nach Abs 1 (hier als gut angenommen). Wäre die Strafe unbedingt gewesen oder
  hätte sie sieben Monate betragen, wäre er nach Abs 3 nicht verlässlich (`jonas_verlaesslichkeit`).
* **Jagd senkt das Mindestalter, der Anspruch bleibt streng:** Mit Jagdkarte, Nachweis der Erforderlichkeit
  für die Jagd und Rechtfertigung hat der verlässliche EWR-Bürger Jonas schon mit 21 Jahren Anspruch auf die
  Waffenbesitzkarte (§ 21 Abs 1 und 1a). Wäre er 22 und ohne Jagdkarte, hätte er weder Anspruch noch käme
  die Ausstellung ins Ermessen der Behörde (Mindestalter 25; `jonas_waffenbesitzkarte`).
* **Zwei Waffen, später fünf, eine Wartefrist:** Die Anzahl ist zunächst mit zwei festzusetzen; auf Antrag
  nach fünf Jahren seit der unbefristeten Bewilligung bis zu fünf (§ 23 Abs 2; `jonas_anzahl`). Die erste
  Schusswaffe darf ihm erst nach 28 Tagen übergeben werden, weil er (ohne Waffenpass) erstmals erwirbt und
  keine Schusswaffe dieser Kategorie in der Zentralen Informationssammlung eingetragen ist (§ 41f;
  `jonas_wartefrist`). Die Repetierbüchse der Kategorie C muss er beim Erwerb unverzüglich bei einem
  ermächtigten Gewerbetreibenden registrieren lassen, außer die Überlassung dauert nur bis zu drei
  Werktage (§ 33; `jonas_registrierung`).
* **Führen:** Mit der Waffenbesitzkarte allein darf er die Flinte nur während der tatsächlichen Jagd
  führen, nicht auf dem Weg ins Wirtshaus; im ungeladenen, geschlossenen Behältnis zum Transport führt er sie
  nicht (`jonas_fuehren`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
WaffG 1996 § 7 (`NOR12066044`), § 8 (`NOR40271898`), § 17 (`NOR40271905`), § 19 (`NOR40119230`), § 20
(`NOR40271907`), § 21 (`NOR40271908`), § 22 (`NOR40271909`), § 23 (`NOR40271910`), § 30 (`NOR40211251`),
§ 33 (`NOR40271914`), § 41a (`NOR40271922`), § 41f (`NOR40271929`).

## Nicht modelliert

* Die Prognose nach § 8 Abs 1 (angenommen gut), ob Jonas die Jagd als Rechtfertigung glaubhaft macht und
  den Nachweis der Erforderlichkeit erbringt (angenommen ja; eine Wertung, `jagdErforderlich := .ja`), ob Tatsachen die
  Annahme eines verfassungsgefährdenden Angriffs rechtfertigen (angenommen nein; Wertung `verfassungsgefaehrdung := .nein`) und ob der
  Besitz für den Beruf erforderlich ist (angenommen nein; Wertung `berufErforderlich := .nein`), Tilgung der Verurteilung.
* Das Verfahren, die Verwahrung (§ 15), Munition (§ 31), ein Waffenverbot nach § 12 WaffG wegen der
  Rauferei (Modul `WaffG.Waffenverbot`; hier angenommen: keines), die jagdrechtlichen Voraussetzungen der Jagdkarte (Landesrecht).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Jungjaeger

open WaffG WaffG.Kategorien WaffG.Verlaesslichkeit WaffG.Dokumente WaffG.Anzahl WaffG.Registrierung

/-- Die Repetierflinte. -/
def flinte : Schusswaffe := { repetierflinte := true }

/-- Das halbautomatische Jagdgewehr mit Zentralfeuer und zwölf Patronen (Variante: zehn). -/
def selbstlader : Schusswaffe := { halbautomatisch := true, zentralfeuer := true, magazin := 12 }

/-- Die Repetierbüchse. -/
def buechse : Schusswaffe := {}

/-- Teil 1: Flinte Kategorie B, Selbstlader mit zwölf Patronen Kategorie A, mit zehn Patronen B,
    Repetierbüchse Kategorie C. -/
theorem jonas_kategorien :
    kategorie flinte = .b ∧ kategorie selbstlader = .a ∧
    kategorie { selbstlader with magazin := 10 } = .b ∧ kategorie buechse = .c := by
  decide

/-- Die Verurteilung von Jonas: drei Monate, bedingt nachgesehen, nicht getilgt, nicht widerrufen. -/
def verurteilung : Verurteilung :=
  { delikt := .gewalt, strafe := .freiheit ⟨3, 0⟩, nachsicht := .bedingt }

/-- Jonas als Person im Sinne von § 8 (Prognose angenommen gut). -/
def jonas : Person := { verurteilungen := [verurteilung] }

/-- Teil 2: Mit bedingter Nachsicht (drei Monate) ist Jonas verlässlich; unbedingt oder mit sieben
    Monaten bedingt nicht (Grund: Abs 3); mit getilgter Verurteilung ebenso verlässlich; mit
    schlechter Prognose nicht (Grund: Abs 1). -/
theorem jonas_verlaesslichkeit :
    pruefen jonas = .verlaesslich ∧
    pruefen { jonas with verurteilungen := [{ verurteilung with nachsicht := .keine }] }
      = .nichtVerlaesslich .abs3 ∧
    pruefen { jonas with verurteilungen := [{ verurteilung with strafe := .freiheit ⟨7, 0⟩ }] }
      = .nichtVerlaesslich .abs3 ∧
    pruefen { jonas with verurteilungen := [{ verurteilung with getilgt := true }] }
      = .verlaesslich ∧
    pruefen { jonas with prognoseGut := false } = .nichtVerlaesslich .abs1 := by
  decide

/-- Jonas als Antragsteller: 23 Jahre, EWR-Bürger, Jagdkarte, Jagd erforderlich und Rechtfertigung. **Annahmen** (Wertungen, hier
    ausdrücklich entschieden): Jonas macht den Nachweis der jagdlichen Erforderlichkeit (`jagdErforderlich := .ja`), keine Tatsachen
    sprechen für einen verfassungsgefährdenden Angriff (`verfassungsgefaehrdung := .nein`), und der Besitz ist für seinen Beruf nicht
    erforderlich (`berufErforderlich := .nein`). Mit der Voreinstellung `offen` wäre das Ergebnis von `waffenbesitzkarte` bei diesen
    Wertungen `Entscheidung.offen` (siehe `WaffG.Dokumente.ausstellung_offen_beispiele`). -/
def antrag : Antragsteller :=
  { alter := 23, ewr := true, verlaesslich := verlaesslich jonas, jagdkarte := true,
    jagdErforderlich := .ja, jagdOderSport := true, verfassungsgefaehrdung := .nein, berufErforderlich := .nein }

/-- Teil 3: Jonas hat Anspruch auf die Waffenbesitzkarte (Mindestalter 21 wegen der Jagdkarte). Wäre er
    22 ohne Jagdkarte, ginge es nicht (Mindestalter 25): weder Anspruch noch Ermessen. Wäre er
    unverlässlich (Strafe unbedingt), bekäme er sie nicht. Ein Nicht-EWR-Bürger gleichen Alters mit
    Jagdkarte hätte keinen Anspruch, aber die Ausstellung läge im Ermessen. -/
theorem jonas_waffenbesitzkarte :
    waffenbesitzkarte antrag = .anspruch ∧
    waffenbesitzkarte { antrag with alter := 22, jagdkarte := false, jagdErforderlich := .nein }
      = .versagt ∧
    waffenbesitzkarte
      { antrag with verlaesslich :=
          verlaesslich { jonas with verurteilungen := [{ verurteilung with nachsicht := .keine }] } }
      = .versagt ∧
    waffenbesitzkarte { antrag with ewr := false } = .ermessen := by
  decide

/-- Teil 4: Anzahl: zwei; nach fünf Jahren auf Antrag fünf; Jonas liegt mit einer Flinte innerhalb von
    zwei, mit dem Selbstlader (Kategorie A nach § 17 Abs 1 Z 8, nur mit Ausnahmebewilligung) und zwei
    Flinten nicht mehr. -/
theorem jonas_anzahl :
    nachFuenfJahren 0 false = 2 ∧ nachFuenfJahren 5 true = 5 ∧
    innerhalbDerAnzahl 2 1 0 0 0 = true ∧
    innerhalbDerAnzahl 2 2 0 1 0 = false := by
  decide

/-- Teil 5a: Die Repetierbüchse (Kategorie C) wird registriert, wenn die Überlassung länger als drei
    Werktage dauert; die Flinte (Kategorie B) nicht (sie steht auf der Waffenbesitzkarte); bei einer
    Überlassung von drei Werktagen entfällt die Registrierung; mit Waffenverbot unterbleibt sie. -/
theorem jonas_registrierung :
    registrierung { kategorie := kategorie buechse } = .registriert ∧
    registrierung { kategorie := kategorie flinte } = .keinePflichtNach33 ∧
    registrierung { kategorie := kategorie buechse, ueberlassungWerktage := 3 } = .kurzUeberlassung ∧
    registrierung { kategorie := kategorie buechse, waffenverbot := true }
      = .unterlassen .waffenverbot := by
  decide

/-- Teil 5b: Erstmaliger Erwerb ohne Waffenpass und ohne Ausfuhr: Wartefrist 28 Tage. Abschluss am
    Tag 100: am Tag 128 noch nicht, am Tag 129 ja. Als Inhaber eines Waffenpasses sofort. -/
theorem jonas_wartefrist :
    ueberlassungErlaubt 100 128 true false false = false ∧
    ueberlassungErlaubt 100 129 true false false = true ∧
    ueberlassungErlaubt 100 100 true true false = true := by
  decide

/-- Teil 6: Mit Waffenbesitzkarte, Jagdkarte und während der Jagd darf Jonas die Flinte führen,
    außerhalb der Jagd nicht; im ungeladenen, geschlossenen Behältnis zum Transport führt er nicht. -/
theorem jonas_fuehren :
    fuhrenKatBZulaessig false true true true = true ∧
    fuhrenKatBZulaessig false true true false = false ∧
    fuehrt { beiSich := true, geschlossenesBehaeltnis := true, nurTransportzweck := true } = false ∧
    fuehrt { beiSich := true } = true := by
  decide

/-- Teil 7: Nach fünf Jahren seit Ausstellung ist die Verlässlichkeit zu überprüfen; bei einem
    Verwahrungsmangel mit geringfügigem Verschulden, unbedeutenden Folgen und hergestelltem Zustand
    nach 14 Tagen wird von der Entziehung abgesehen. -/
theorem jonas_ueberpruefung :
    ueberpruefungFaellig 60 false = true ∧ ueberpruefungFaellig 59 false = false ∧
    entscheidung (.nichtVerlaesslich .abs1) (some ⟨true, true, true, 14⟩) = .absehenVonEntziehung := by
  decide

end AustrianLawLean.Faelle.Jungjaeger
