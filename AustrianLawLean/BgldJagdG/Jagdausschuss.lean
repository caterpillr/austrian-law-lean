import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Jagdgesetz 2017: Jagdausschuss der Jagdgenossenschaft (§§ 22, 23, 25 bis 28, 30, 31)

Fassung: RIS, Landesrecht Burgenland, geltende Fassung am 28. Dezember 2026. Burgenländisches Jagdgesetz 2017, StF LGBl. Nr. 24/2017,
Gesetzesnummer 20001124. Dokumentnummern: § 22 (`LBG40018910`), § 23 (`LBG40018911`), § 25 (`LBG40023478`), § 26 (`LBG40018914`),
§ 27 (`LBG40023388`), § 28 (`LBG40018916`), § 30 (`LBG40023389`), § 31 (`LBG40018919`), § 170 (`LBG40026698`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 22 Abs 2 (Auszug):** „Der Jagdausschuss besteht aus der Bürgermeisterin oder dem Bürgermeister, im Verhinderungsfall aus deren
  oder dessen Stellvertretung, und aus sechs von der Jagdgenossenschaft aus ihrer Mitte mit Stimmenmehrheit gewählten Mitgliedern und
  ebenso vielen Ersatzmitgliedern.“
* **§ 23 Abs 2 (Auszug):** „[…] dass auf eine Grundfläche bis zu 2 ha eine Stimme, auf eine Grundfläche von mehr als 2 bis 5 ha zwei
  Stimmen, auf eine Grundfläche von mehr als 5 bis 10 ha vier Stimmen, auf eine Grundfläche von mehr als 10 bis 15 ha sechs Stimmen und
  so fort bis zu 50 ha auf je weitere 5 ha zwei Stimmen mehr entfallen.“ […] „[…] mehr als 20 Stimmen auf sich vereinigen.“
* **§ 23 Abs 3 (Auszug):** „Wählbar in den Jagdausschuss sind jene Mitglieder der Jagdgenossenschaft, die das 18. Lebensjahr vor dem
  1. Jänner des Jahres, in dem die Jagdausschusswahl stattfindet, vollendet haben […]“
* **§ 23 Abs 3 Satz 2:** „Dies gilt auch bei nichteigenberechtigten Personen für deren gesetzliche Vertreterinnen oder Vertreter, bei
  juristischen Personen, Personengesellschaften des Handelsrechtes sowie bei Miteigentümerinnen oder Miteigentümern für deren
  bevollmächtigte Vertreterinnen oder Vertreter.“
* **§ 25 Abs 4 (Auszug):** „Die Wahlliste (Teilwahlliste) ist binnen einer Woche nach Ablauf der in Abs. 1 bestimmten Frist durch zwei
  Wochen während der Amtsstunden im Gemeindeamt […] aufzulegen […]“
* **§ 26 Abs 1 (Auszug):** „Zwischen Ausschreibung und Durchführung hat ein Zeitraum von wenigstens vier Wochen zu liegen.“
* **§ 26 Abs 2 (Auszug):** „[…] ihre Wahlvorschläge spätestens am neunten Tag vor dem Wahltag schriftlich […] einzureichen.“
* **§ 26 Abs 4 (Auszug):** „Wurde kein Wahlvorschlag eingebracht, so hat die Wahl zu unterbleiben. In diesem Falle sowie dann, wenn für
  die Wahl des Jagdausschusses weniger als 30% der Gesamtstimmenanzahl des Genossenschaftsjagdgebietes abgegeben wurde, haben die
  Mitglieder des Gemeinderates die Funktion des Jagdausschusses auszuüben.“
* **§ 27 Abs 2 Z 1:** „alle natürlichen Personen, die spätestens am Tag vor der Jagdausschusswahl das 18. Lebensjahr vollendet haben;“
* **§ 28 Abs 2 (Auszug):** „Die Anfechtung der Wahl ist innerhalb von zwei Wochen nach Verlautbarung des Wahlergebnisses bei der
  Bürgermeisterin oder dem Bürgermeister am jeweiligen Gemeindeamt schriftlich einzubringen. Über die Anfechtung entscheidet die
  Bezirksverwaltungsbehörde […]“
* **§ 33 Abs 3 AVG** (`NOR40254631`, Auszug): „In die Frist werden nicht eingerechnet: 1. die Tage von der Übergabe an einen Zustelldienst im Sinne des § 2
  Z 7 ZustG zur Übermittlung an die Behörde bis zum Einlangen bei dieser (Postlauf); […]“
* **Art I Abs 2 Z 1 EGVG** (`NOR40148193`): „das AVG auf das behördliche Verfahren der Verwaltungsbehörden“
* **§ 30 Abs 3 (Auszug):** „Ein solcher Beschluss bedarf der Zustimmung von mindestens zwei Dritteln sämtlicher Mitglieder des
  Jagdausschusses.“
* **§ 30 Abs 5 (Auszug):** „[…] spätestens am dritten Tag vor der Sitzung gegen Nachweis schriftlich eingeladen wurden und außer dem
  Vorsitz mindestens die Hälfte der Mitglieder des Ausschusses an der Beschlussfassung teilnahm. Ladungsmängel gelten bei rechtzeitigem
  Erscheinen als behoben.“
* **§ 30 Abs 6 (Auszug):** „[…] innerhalb von acht Tagen einzuberufen, wenn es mindestens ein Drittel der Ausschussmitglieder unter
  Bekanntgabe mindestens eines Verhandlungsgegenstandes verlangt.“
* **§ 30 Abs 10 (Auszug):** „Bei Stimmengleichheit gibt die Stimme der Obfrau oder des Obmannes den Ausschlag.“
* **§ 30 Abs 11 (Auszug):** „Die Aufhebung eines Beschlusses des Jagdausschusses ist nicht mehr zulässig, wenn seit der
  Beschlussfassung mehr als drei Jahre verstrichen sind.“
* **§ 31 Abs 2 Z 1 (Auszug):** „Als eine solche Weigerung gilt ein zweimaliges, aufeinanderfolgendes, unentschuldigtes Fernbleiben von
  ordnungsgemäß einberufenen Jagdausschusssitzungen;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz trat am 1. Mai 2017 in Kraft (§ 170 Abs 1). Die Funktionen mit einem Tag geben davor `none` (Bgld. Jagdgesetz 2004, nicht
gelesen). § 25 (Fassung seit 12. März 2021), § 27 und § 30 (seit 27. Februar 2021) wurden mit den Fassungen vom 1. Juni 2017
verglichen: In § 25 und § 27 sind nur Bezeichnungen geändert, § 30 Abs 11 erhielt den Satz über die Einschau (hier nicht gerechnet).

Im Frühjahr 2020 waren Fristen in anhängigen Verwaltungsverfahren unterbrochen oder nicht eingerechnet (COVID-19-VwBG). Ob das jede hier
gerechnete Frist erfasst, ist nicht geprüft: Die Fristen dieser Module, die den Zeitraum vom 22. März bis 30. April 2020 berühren, sind dort
`offen` statt `nein`.

Die beim Inkrafttreten laufenden Funktionsperioden der Jagdausschüsse bleiben unberührt (§ 171 Abs 1); für sie rechnet das Modell die
Zusammensetzung und Wahl nicht.

**Postlauf (Lesart offen):** Über die Anfechtung entscheidet die Bezirksverwaltungsbehörde; nach Art I Abs 2 Z 1 EGVG gilt für ihr Verfahren
das AVG (Art I Abs 3 Z 4 EGVG nimmt diese Wahl nicht aus). Ob § 33 Abs 3 AVG auch für die Aufgabe an das Gemeindeamt als gesetzliche
Einbringungsstelle gilt, ist nicht durch Rechtsprechung geprüft: Wurde rechtzeitig zur Post gegeben, aber zu spät eingelangt, ist das Ergebnis
`offen`, nie `nein`. Dasselbe gilt in `BgldJagdG.Versteigerung` und `BgldJagdG.Pachtbetrag` für die Beschwerden beim Obmann.

**Weitere Lesarten und Annahmen:** Ein Lebensjahr ist mit Ablauf des Tages vor dem Geburtstag vollendet. Mitglied der Jagdgenossenschaft ist nur, auf
dessen Grund die Jagd nicht ruht (§ 21); bei den Stimmen ist angenommen, dass auf der gezählten Fläche die Jagd nicht ruht.

## Rechtsprechung

Abgefragt am 28. Dezember 2026: „JagdG Bgld 2017“ mit §§ 23 und 30 (VwGH, Rechtssätze): je 0 Treffer. Die übrigen Bestimmungen dieses Moduls wurden nicht einzeln abgefragt. Das belegt nicht, dass es
keine Entscheidung gibt.

## Befunde

* **Die Stimmen wachsen nicht gleichmäßig mit der Fläche (`teilung_mehr_stimmen`):** 2 ha in einer Hand zählen eine Stimme, dieselben
  2 ha in zwei Händen zu je 1 ha zwei Stimmen. Über 50 ha kommt nichts mehr dazu (`stimmen_deckel`).
* **Ab mehr als 2 ha ist die Stimmenzahl doppelt die Zahl der angefangenen 5 ha (`stimmen_je_fuenf`).** Das ist die Staffel des § 23 Abs 2
  in einer Formel.
* **Wie groß „die Hälfte“ beim Beschluss ist, lässt der Text offen (`beschlussfaehig_offen_bgld_jagd`):** „außer dem Vorsitz mindestens die Hälfte
  der Mitglieder“ kann die Hälfte aller Mitglieder oder die Hälfte der Mitglieder ohne den Vorsitz meinen. Bei sieben Mitgliedern ist der
  Ausschuss mit dem Vorsitz und drei weiteren Teilnehmern danach beschlussfähig oder nicht.

## Nicht modelliert

* § 25 Abs 4 die Amtsstunden und die Kundmachung der Auflage, § 26 Abs 1 Satz 1 (Ausschreibung binnen einer Woche).
* § 22 Abs 1 und 4 (Verwaltung durch den Ausschuss, Wahl der Obfrau oder des Obmannes: Los), § 24 (Wahlkommissionen), § 29 (Wahlordnung).
* § 23 Abs 3 die Wahlausschließungsgründe nach § 18 Gemeindewahlordnung 1992 (nur als Tatsache), § 25 Abs 2, 3 und 5.
* § 26 Abs 3 und 5, § 27 Abs 1, 3 bis 5 (Verhältniswahl ohne Rechenregel im Gesetz); bei Abs 2 Z 2 bis 5 die Form der Vollmacht und die
  Erwachsenenvertretung (nur als Eingabe `vertritt`).
* § 30 Abs 2, 4, 7 und 9, die Wahrung der Fristen bei Zustellung, § 31 Abs 1, 3 und 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 bis 31 Burgenländisches Jagdgesetz 2017: Stimmen nach Fläche, Wahlfristen, 30-Prozent-Schwelle, Ladung und Beschlussfähigkeit des Jagdausschusses | `teilung_mehr_stimmen`, `stimmen_je_fuenf`, `beschlussfaehig_offen_bgld_jagd`

namespace AustrianLawLean.BgldJagdG.Jagdausschuss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender endeAvgOderArt5 rechtzeitigAvgOderArt5)
open AustrianLawLean.Grundlagen.Datum (vollendetBisAblauf vollendetAmAnfang)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfristAnhaengig covidNeubeginn)

/-- § 170 Abs 1: Inkrafttreten. -/
def giltAb : Datum := ⟨2017, 5, 1⟩

/-- § 22 Abs 2 und 3: Zahl der Mitglieder (ohne Ersatzmitglieder) bei `gemeinden` beteiligten Gemeinden: sechs gewählte und je Gemeinde die
    Bürgermeisterin oder der Bürgermeister. `none` ohne Gemeinde. -/
def mitgliederzahl (gemeinden : Nat) : Option Nat := if gemeinden = 0 then none else some (6 + gemeinden)

/-- § 23 Abs 2: Stimmen eines Mitglieds der Jagdgenossenschaft mit `flaeche` Quadratmetern. Ohne Fläche keine Stimme. -/
def stimmen (flaeche : Nat) : Nat :=
  if flaeche = 0 then 0
  else if flaeche ≤ 20000 then 1
  else min 20 (2 * ((flaeche + 49999) / 50000))

/-- § 23 Abs 3: Wählbarkeit. `vertritt`: gesetzliche oder bevollmächtigte Vertretung eines Mitglieds nach Satz 2. `ausgeschlossen`: eine Verurteilung, die nach § 18 Gemeindewahlordnung 1992 ausschlösse. Das 18. Lebensjahr
    muss vor dem 1. Jänner des Wahljahres vollendet sein, also spätestens mit Ablauf des 31. Dezember davor. -/
def waehlbar (mitglied vertritt : Bool) (geburt : Datum) (wahljahr : Nat) (ausgeschlossen : Bool) : Option Bool :=
  if wahljahr < 2017 then none
  else some ((mitglied || vertritt) && vollendetBisAblauf geburt ⟨wahljahr - 1, 12, 31⟩ 18 && !ausgeschlossen)

/-- § 27 Abs 2: Stimmrecht. Z 1: natürliche Person (`mitglied`), deren 18. Lebensjahr spätestens am Tag vor der Wahl vollendet ist. Z 2 bis 5:
    gesetzliche Vertretung, Erwachsenenvertretung oder schriftlich Bevollmächtigte einer juristischen Person, Personengesellschaft oder
    Miteigentumsgemeinschaft (`vertritt`); ein Alter nennt der Text für sie nicht. -/
def stimmberechtigt (mitglied vertritt : Bool) (geburt wahltag : Datum) : Option Bool :=
  if Datum.lt wahltag giltAb then none else some ((mitglied && vollendetAmAnfang geburt wahltag 18) || vertritt)

/-- § 25 Abs 1 und 4: Die Wahlliste ist binnen vier Wochen nach der Feststellung des Jagdgebietes anzulegen; die Auflage muss binnen einer
    weiteren Woche beginnen. Vor der Feststellung gibt es `none`. `listeRechtzeitig` und `auflageRechtzeitig` prüfen den Tag; freie Endtage nach § 33 Abs 2 AVG oder Art 5 EuFrÜb
    (offen, welche Regel). -/
def listeRechtzeitig (feststellung tag : Datum) : Option Wertung :=
  if Datum.lt feststellung giltAb || Datum.lt tag feststellung then none
  else some (rechtzeitigAvgOderArt5 (feststellung.plusTage 28) tag)

/-- § 25 Abs 4: Beginn der Auflage binnen einer Woche nach Ablauf der vier Wochen. Endet die Vierwochenfrist erst an einem verschobenen Tag,
    ist offen, ob die Woche ab dort läuft. Beginnt die Auflage schon vor Ablauf der vier Wochen, ist das Ergebnis `offen`, vor der Feststellung
    `none`. -/
def auflageRechtzeitig (feststellung beginn : Datum) : Option Wertung :=
  if Datum.lt feststellung giltAb || Datum.lt beginn feststellung then none
  else if Datum.le beginn (feststellung.plusTage 28) then some offen
  else
    let schub := (endeAvgOderArt5 (feststellung.plusTage 28)).spaet - (feststellung.plusTage 28).toTag
    some (if rechtzeitigAvgOderArt5 (feststellung.plusTage 35) beginn = ja then ja
      else if rechtzeitigAvgOderArt5 (feststellung.plusTage (35 + schub)) beginn = nein then nein
      else offen)

/-- § 25 Abs 4: Einspruch gegen die Wahlliste innerhalb der zweiwöchigen Auflage, die am Tag `beginn` anfängt. Ob der erste Tag zu den zwei
    Wochen zählt, ist offen (13. oder 14. Tag danach). `none` vor dem 1. Mai 2017 oder vor dem Beginn der Auflage. -/
def einspruchRechtzeitig (beginn tag : Datum) : Option Wertung :=
  if Datum.lt beginn giltAb || Datum.lt tag beginn then none
  else some (if rechtzeitigAvgOderArt5 (beginn.plusTage 13) tag = ja then ja
    else if rechtzeitigAvgOderArt5 (beginn.plusTage 14) tag = nein then nein else offen)

/-- § 26 Abs 1: Zwischen Ausschreibung und Durchführung liegen wenigstens vier Wochen. Liegen genau 27 volle Tage dazwischen (Wahl am 28. Tag),
    ist offen, ob das genügt. -/
def ausschreibungReicht (ausschreibung wahltag : Datum) : Option Wertung :=
  if Datum.lt ausschreibung giltAb then none
  else some (if Datum.le (ausschreibung.plusTage 29) wahltag then ja else if Datum.le (ausschreibung.plusTage 28) wahltag then offen else nein)

/-- § 26 Abs 2: Wahlvorschlag am Tag `eingang` rechtzeitig, spätestens am neunten Tag vor dem Wahltag. Zurückberechnet: Fällt der neunte Tag
    auf einen freien Tag, ist zwischen ihm und dem vorangehenden Werktag offen. -/
def vorschlagRechtzeitig (wahltag eingang : Datum) : Option Wertung :=
  if Datum.lt wahltag giltAb then none
  else some ((Fristfunktion.rueckwaerts.ende (argKalender .offen) (wahltag.toTag - 9)).rechtzeitig eingang.toTag)

/-- § 26 Abs 4: Üben die Mitglieder des Gemeinderates die Funktion des Jagdausschusses aus? `abgegeben` und `gesamt` sind Stimmen nach § 23
    Abs 2. `none` bei mehr abgegebenen als vorhandenen Stimmen oder ohne Stimmen. -/
def gemeinderatUebernimmt (vorschlaege abgegeben gesamt : Nat) : Option Bool :=
  if gesamt = 0 || decide (gesamt < abgegeben) then none
  else some (decide (vorschlaege = 0) || decide (10 * abgegeben < 3 * gesamt))

/-- § 28 Abs 1: Wer anfechten darf: die zustellbevollmächtigte Vertretung eines Wahlvorschlags oder ein wahlberechtigtes Mitglied. -/
def anfechtungsbefugt (zustellbevollmaechtigt wahlberechtigtesMitglied : Bool) : Bool :=
  zustellbevollmaechtigt || wahlberechtigtesMitglied

/-- Frist eines Anbringens von `tage` Tagen ab `ereignis`, das am Tag `eingang` einlangt und (falls mit der Post) am Tag `aufgabe` aufgegeben
    wurde. Am Einlangen rechtzeitig: `ja`. Nur bei der Aufgabe rechtzeitig: `offen`, weil der Postlauf nach § 33 Abs 3 AVG nicht einzurechnen
    sein kann (Lesart im Kopf). Berührt die Frist den 22. März bis 30. April 2020, ist `offen` statt `nein` (COVID-19-VwBG). `none` vor dem
    Inkrafttreten, für ein Einlangen oder eine Aufgabe vor dem Ereignis und für eine Aufgabe nach dem Einlangen. -/
def anbringenFrist (ereignis : Datum) (tage : Nat) (eingang : Datum) (aufgabe : Option Datum) : Option Wertung :=
  if Datum.lt ereignis giltAb || Datum.lt eingang ereignis || aufgabe.any (fun a => Datum.lt a ereignis || Datum.lt eingang a) then none
  else
    let am := fun tag => antragsfristAnhaengig ereignis (ereignis.plusTage tage) (covidNeubeginn.plusTage tage) tag
    some (match am eingang, aufgabe with
      | .nein, some a => if am a = nein then nein else offen
      | w, _ => w)

/-- § 28 Abs 2: Anfechtung binnen zwei Wochen nach Verlautbarung, siehe `anbringenFrist`. -/
def anfechtungRechtzeitig (verlautbarung eingang : Datum) (aufgabe : Option Datum) : Option Wertung :=
  anbringenFrist verlautbarung 14 eingang aufgabe

/-- § 30 Abs 1: Die erste Sitzung ist binnen acht Tagen nach Ablauf der Anfechtungsfrist oder nach der endgültigen Entscheidung (`ab`)
    einzuberufen und binnen weiterer acht Tage abzuhalten. Ob die weiteren acht Tage ab der Einberufung oder ab dem Ende der ersten acht Tage
    laufen, ist offen: Wo die beiden Lesarten auseinandergehen, ist das Ergebnis `offen`. `none` für eine Einberufung vor `ab` und für eine
    Sitzung vor der Einberufung. -/
def ersteSitzungRechtzeitig (ab einberufen sitzung : Datum) : Option Wertung :=
  if Datum.lt ab giltAb || Datum.lt einberufen ab || Datum.lt sitzung einberufen then none
  else
    let abEinberufung := rechtzeitigAvgOderArt5 (einberufen.plusTage 8) sitzung
    let schub := (endeAvgOderArt5 (ab.plusTage 8)).spaet - (ab.plusTage 8).toTag
    let abFristende := if rechtzeitigAvgOderArt5 (ab.plusTage 16) sitzung = ja then ja
      else if rechtzeitigAvgOderArt5 (ab.plusTage (16 + schub)) sitzung = nein then nein else offen
    some (und (rechtzeitigAvgOderArt5 (ab.plusTage 8) einberufen) (if abEinberufung = abFristende then abEinberufung else offen))

/-- § 30 Abs 5: Ladung spätestens am dritten Tag vor der Sitzung. `erschienenRechtzeitig` heilt den Ladungsmangel für die erschienene Person.
    Zurückberechnet, siehe `vorschlagRechtzeitig`. -/
def ladungWirksam (sitzung zugang : Datum) (mitVerhandlungsgegenstaenden schriftlichMitNachweis erschienenRechtzeitig : Bool) : Option Wertung :=
  if Datum.lt sitzung giltAb then none
  else
    let frist := (Fristfunktion.rueckwaerts.ende (argKalender .offen) (sitzung.toTag - 3)).rechtzeitig zugang.toTag
    some (oder (ofBool erschienenRechtzeitig) (und (ofBool (mitVerhandlungsgegenstaenden && schriftlichMitNachweis)) frist))

/-- § 30 Abs 5: Beschlussfähigkeit hinsichtlich der Teilnahme: `weitere` sind die Teilnehmenden ohne den Vorsitz. `ja`, wenn sie mindestens
    die Hälfte aller Mitglieder sind, `nein`, wenn sie nicht einmal die Hälfte der Mitglieder ohne den Vorsitz sind, dazwischen `offen`.
    `none` bei unmöglichen Zahlen. -/
def beschlussfaehig (mitglieder weitere : Nat) : Option Wertung :=
  if mitglieder = 0 || decide (mitglieder ≤ weitere) then none
  else some (if mitglieder ≤ 2 * weitere then ja else if 2 * weitere < mitglieder - 1 then nein else offen)

/-- § 30 Abs 3: Ist die Mehrheit für die Abwahl der Obfrau oder des Obmannes (oder der Stellvertretung) erreicht: mindestens zwei Drittel
    sämtlicher Mitglieder? Gültig ist der Beschluss nur unter Abs 5 (Ladung, Teilnahme: `ladungWirksam`, `beschlussfaehig`). -/
def abgewaehlt (mitglieder ja' : Nat) : Option Bool :=
  if mitglieder = 0 || decide (mitglieder < ja') then none else some (decide (2 * mitglieder ≤ 3 * ja'))

/-- § 30 Abs 6: Muss auf Verlangen einberufen werden? Mindestens ein Drittel der Mitglieder mit mindestens einem Verhandlungsgegenstand. -/
def verlangenBindet (mitglieder verlangende gegenstaende : Nat) : Bool :=
  decide (0 < mitglieder) && decide (mitglieder ≤ 3 * verlangende) && decide (verlangende ≤ mitglieder) && decide (0 < gegenstaende)

/-- § 30 Abs 6: Einberufung binnen acht Tagen ab Verlangen, Sitzung binnen weiterer acht Tage (beide Lesarten wie bei Abs 1). -/
def verlangteSitzungRechtzeitig (verlangen einberufen sitzung : Datum) : Option Wertung := ersteSitzungRechtzeitig verlangen einberufen sitzung

/-- § 30 Abs 8: Ausschluss von Beratung und Beschlussfassung. `betrifftSelbst`: Befreiung von einer Verpflichtung, Vorteil, Rechtsgeschäft oder
    Rechtsstreit mit der Jagdgenossenschaft; `angehoerigeGrad` ist `some g`, wenn das für Ehegatten, eingetragene Partner (`g = 0`) oder
    Verwandte und Verschwägerte im Grad `g` gilt. -/
def ausgeschlossen (betrifftSelbst : Bool) (angehoerigeGrad : Option Nat) : Bool :=
  betrifftSelbst || (match angehoerigeGrad with
    | some g => decide (g ≤ 2)
    | none => false)

/-- § 30 Abs 10: Ist die einfache Mehrheit der Stimmen erreicht? Bei Gleichheit entscheidet die Stimme der Obfrau oder des Obmannes. Gilt nicht
    für die Beschlüsse nach Abs 3, § 36 Abs 2 und § 50 Abs 6. Gültig ist der Beschluss nur unter Abs 5 (Ladung, Teilnahme). -/
def beschlossen (dafuer dagegen : Nat) (vorsitzDafuer : Bool) : Bool :=
  decide (dagegen < dafuer) || (dafuer == dagegen && decide (0 < dafuer) && vorsitzDafuer)

/-- § 30 Abs 11: Darf die Bezirksverwaltungsbehörde einen gesetzwidrigen Beschluss noch am Tag `am` aufheben? „mehr als drei Jahre“ schließt
    den dritten Jahrestag noch ein. -/
def aufhebungZulaessig (beschluss am : Datum) : Option Bool :=
  if Datum.lt beschluss giltAb then none else some (Datum.le am (beschluss.plusJahre 3))

/-- § 31 Abs 2 Z 1: Zweimaliges aufeinanderfolgendes unentschuldigtes Fernbleiben von ordnungsgemäß einberufenen Sitzungen gilt als
    Weigerung. `sitzungen` in zeitlicher Folge: `true` = unentschuldigt ferngeblieben. -/
def zweimalInFolge : List Bool → Bool
  | true :: true :: _ => true
  | _ :: rest => zweimalInFolge rest
  | [] => false

/-- § 31 Abs 2 Z 1: Satz 1 verlangt, dass sich das Mitglied trotz schriftlicher Aufforderung weigert. **Lesart:** Ohne festgestellte
    Aufforderung (`aufgefordert`) bleibt das zweimalige Fernbleiben `offen`. -/
def giltAlsWeigerung (aufgefordert : Bool) (sitzungen : List Bool) : Wertung :=
  if zweimalInFolge sitzungen then (if aufgefordert then ja else offen) else nein

/-! ## Sätze -/

example : mitgliederzahl 1 = some 7 ∧ mitgliederzahl 3 = some 9 ∧ mitgliederzahl 0 = none := by decide

/-- § 23 Abs 2: Die Staffel an den Grenzen (1 ha = 10 000 m²). -/
theorem staffel_grenzen_bgld_jagd :
    stimmen 0 = 0 ∧ stimmen 20000 = 1 ∧ stimmen 20001 = 2 ∧ stimmen 50000 = 2 ∧ stimmen 50001 = 4 ∧ stimmen 100000 = 4 ∧
    stimmen 100001 = 6 ∧ stimmen 150000 = 6 ∧ stimmen 450000 = 18 ∧ stimmen 450001 = 20 ∧ stimmen 500000 = 20 ∧ stimmen 900000 = 20 := by
  decide

/-- § 23 Abs 2 letzter Satz: nie mehr als 20 Stimmen. -/
theorem stimmen_deckel (a : Nat) : stimmen a ≤ 20 := by
  unfold stimmen; split
  · omega
  · split <;> omega

/-- § 23 Abs 2: Über 2 ha ist die Stimmenzahl das Doppelte der angefangenen 5 ha, höchstens 20. -/
theorem stimmen_je_fuenf (a : Nat) (h : 20000 < a) : stimmen a = min 20 (2 * ((a + 49999) / 50000)) := by
  have h0 : a ≠ 0 := by omega
  have h1 : ¬ a ≤ 20000 := by omega
  simp [stimmen, h0, h1]

example : stimmen 123456 = min 20 (2 * ((123456 + 49999) / 50000)) := stimmen_je_fuenf 123456 (by omega)

/-- § 23 Abs 2: Mehr Fläche gibt nie weniger Stimmen. -/
theorem stimmen_monoton_bgld_jagd (a b : Nat) (h : a ≤ b) : stimmen a ≤ stimmen b := by
  unfold stimmen
  split
  · omega
  · have hb : b ≠ 0 := by omega
    simp only [hb, ite_false]
    split <;> split <;> omega

example : stimmen 30000 ≤ stimmen 70000 := stimmen_monoton_bgld_jagd _ _ (by omega)

/-- § 23 Abs 2: Dieselbe Fläche in zwei Händen kann mehr Stimmen haben als in einer: zweimal 1 ha gegen einmal 2 ha. -/
theorem teilung_mehr_stimmen : stimmen 10000 + stimmen 10000 = 2 ∧ stimmen 20000 = 1 := by decide

/-- § 23 Abs 3 und § 27 Abs 2 Z 1: Wählbar ist, wer am 1. Jänner 2012 geboren ist, bei der Wahl 2030; am 2. Jänner 2012 Geborene nicht.
    Stimmen darf, wer am Tag vor der Wahl 18 ist. -/
theorem alter_grenzen_bgld_jagd :
    waehlbar true false ⟨2012, 1, 1⟩ 2030 false = true ∧ waehlbar true false ⟨2012, 1, 2⟩ 2030 false = false ∧
    waehlbar true false ⟨1980, 1, 1⟩ 2030 true = false ∧ waehlbar false false ⟨1980, 1, 1⟩ 2030 false = false ∧
    waehlbar false true ⟨1980, 1, 1⟩ 2030 false = true ∧
    stimmberechtigt true false ⟨2012, 3, 1⟩ ⟨2030, 3, 1⟩ = true ∧ stimmberechtigt true false ⟨2012, 3, 2⟩ ⟨2030, 3, 1⟩ = false ∧
    stimmberechtigt false true ⟨1980, 1, 1⟩ ⟨2030, 3, 1⟩ = true ∧ stimmberechtigt false false ⟨1980, 1, 1⟩ ⟨2030, 3, 1⟩ = false := by
  decide +kernel

/-- § 25 Abs 1 und 4: Feststellung am 4. März 2030: die Liste bis 1. April, die Auflage bis 8. April. -/
theorem wahlliste_fristen :
    listeRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 4, 1⟩ = some ja ∧ listeRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 4, 2⟩ = some nein ∧
    auflageRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 4, 8⟩ = some ja ∧ auflageRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 4, 9⟩ = some nein ∧
    listeRechtzeitig ⟨2017, 4, 30⟩ ⟨2017, 5, 1⟩ = none ∧
    auflageRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 1⟩ = none ∧ auflageRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 20⟩ = some offen := by decide +kernel

/-- § 26 Abs 1: Ab 28 vollen Zwischentagen sicher, bei 27 offen, bei 26 nicht. -/
theorem ausschreibung_grenze_bgld_jagd :
    ausschreibungReicht ⟨2030, 3, 4⟩ ⟨2030, 4, 2⟩ = some ja ∧ ausschreibungReicht ⟨2030, 3, 4⟩ ⟨2030, 4, 1⟩ = some offen ∧
    ausschreibungReicht ⟨2030, 3, 4⟩ ⟨2030, 3, 31⟩ = some nein := by
  decide +kernel

/-- § 25 Abs 4: Feststellung am 2. Mai 2030: Die vier Wochen enden am Feiertag 30. Mai, also erst am 31. Mai; der 7. Juni ist darum für die
    Auflage offen, der 8. Juni zu spät (er ist ein Samstag vor Pfingsten). -/
theorem auflage_nach_feiertag :
    auflageRechtzeitig ⟨2030, 5, 2⟩ ⟨2030, 6, 6⟩ = some ja ∧ auflageRechtzeitig ⟨2030, 5, 2⟩ ⟨2030, 6, 7⟩ = some offen ∧
    auflageRechtzeitig ⟨2030, 5, 2⟩ ⟨2030, 6, 8⟩ = some nein := by decide +kernel

/-- § 30 Abs 1: Einberufen am 6. März 2030, Sitzung am 18. März: nach der Lesart ab der Einberufung zu spät, nach der ab dem Ende der ersten
    acht Tage rechtzeitig, darum offen. Eine Sitzung vor der Einberufung gibt `none`. -/
theorem erste_sitzung_lesarten :
    ersteSitzungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 6⟩ ⟨2030, 3, 18⟩ = some offen ∧
    ersteSitzungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 12⟩ ⟨2030, 3, 1⟩ = none ∧
    ersteSitzungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 1⟩ ⟨2030, 3, 2⟩ = none ∧
    ersteSitzungRechtzeitig ⟨2030, 3, 23⟩ ⟨2030, 3, 25⟩ ⟨2030, 4, 9⟩ = some offen := by decide +kernel

/-- § 26 Abs 2: Wahltag Mittwoch 10. April 2030: der neunte Tag davor ist Montag, der 1. April. Wahltag Dienstag 9. April 2030: Der neunte
    Tag ist Sonntag, der 31. März; Samstag (30. März) noch rechtzeitig, am Sonntag offen. -/
theorem vorschlag_frist :
    vorschlagRechtzeitig ⟨2030, 4, 10⟩ ⟨2030, 4, 1⟩ = some ja ∧ vorschlagRechtzeitig ⟨2030, 4, 10⟩ ⟨2030, 4, 2⟩ = some nein ∧
    vorschlagRechtzeitig ⟨2030, 4, 9⟩ ⟨2030, 3, 30⟩ = some ja ∧ vorschlagRechtzeitig ⟨2030, 4, 9⟩ ⟨2030, 3, 31⟩ = some offen ∧
    vorschlagRechtzeitig ⟨2030, 4, 9⟩ ⟨2030, 4, 1⟩ = some nein := by decide +kernel

/-- § 26 Abs 4: genau 30 % genügen für die Wahl; darunter oder ohne Vorschlag übernimmt der Gemeinderat. -/
theorem dreissig_prozent_bgld_jagd :
    gemeinderatUebernimmt 1 30 100 = some false ∧ gemeinderatUebernimmt 1 29 100 = some true ∧
    gemeinderatUebernimmt 0 100 100 = some true ∧ gemeinderatUebernimmt 1 101 100 = none := by decide

/-- § 26 Abs 4: Ohne Wahlvorschlag übernimmt der Gemeinderat, gleich wie viele Stimmen. -/
theorem ohne_vorschlag_gemeinderat (abgegeben gesamt : Nat) (h : 0 < gesamt) (ha : abgegeben ≤ gesamt) :
    gemeinderatUebernimmt 0 abgegeben gesamt = some true := by
  have h0 : gesamt ≠ 0 := by omega
  have h1 : ¬ gesamt < abgegeben := by omega
  simp [gemeinderatUebernimmt, h0, h1]

example : gemeinderatUebernimmt 0 7 10 = some true := ohne_vorschlag_gemeinderat 7 10 (by omega) (by omega)

example : anfechtungsbefugt true false = true ∧ anfechtungsbefugt false true = true ∧ anfechtungsbefugt false false = false := by decide

/-- § 28 Abs 2: Verlautbarung am 4. März 2030: letzter Tag ist der 18. März. Am 18. März aufgegeben und am 19. eingelangt ist offen. -/
theorem anfechtung_frist_bgld_jagd :
    anfechtungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 18⟩ none = some ja ∧ anfechtungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 19⟩ none = some nein ∧
    anfechtungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 19⟩ (some ⟨2030, 3, 18⟩) = some offen ∧
    anfechtungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 20⟩ (some ⟨2030, 3, 19⟩) = some nein ∧
    anfechtungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 1⟩ none = none := by
  decide +kernel

/-- COVID-19: Verlautbarung am 16. März 2020, Einlangen am 4. Mai 2020: offen statt nein. -/
example : anfechtungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 5, 4⟩ none = some offen ∧
    anfechtungRechtzeitig ⟨2019, 3, 4⟩ ⟨2019, 5, 4⟩ none = some nein := by decide +kernel

/-- § 25 Abs 4: Auflage ab Mittwoch, 6. März 2030: bis 19. März (13. Tag) sicher, am 20. März (14. Tag) offen, am 21. März zu spät. -/
theorem einspruch_wahlliste :
    einspruchRechtzeitig ⟨2030, 3, 6⟩ ⟨2030, 3, 19⟩ = some ja ∧ einspruchRechtzeitig ⟨2030, 3, 6⟩ ⟨2030, 3, 20⟩ = some offen ∧
    einspruchRechtzeitig ⟨2030, 3, 6⟩ ⟨2030, 3, 21⟩ = some nein ∧ einspruchRechtzeitig ⟨2030, 3, 6⟩ ⟨2030, 3, 1⟩ = none := by
  decide +kernel

/-- § 30 Abs 1: acht Tage zur Einberufung, acht weitere zur Sitzung. -/
theorem erste_sitzung_frist :
    ersteSitzungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 12⟩ ⟨2030, 3, 20⟩ = some ja ∧
    ersteSitzungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 13⟩ ⟨2030, 3, 20⟩ = some nein ∧
    ersteSitzungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 12⟩ ⟨2030, 3, 21⟩ = some nein ∧
    verlangteSitzungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 12⟩ ⟨2030, 3, 20⟩ = some ja := by decide +kernel

/-- § 30 Abs 5: Ladung für Donnerstag, 14. März 2030: Zugang am 11. März genügt, am 12. März nicht, außer die Person erscheint rechtzeitig;
    ohne Verhandlungsgegenstände oder ohne Nachweis hilft nur das Erscheinen. -/
theorem ladung_frist :
    ladungWirksam ⟨2030, 3, 14⟩ ⟨2030, 3, 11⟩ true true false = some ja ∧
    ladungWirksam ⟨2030, 3, 14⟩ ⟨2030, 3, 12⟩ true true false = some nein ∧
    ladungWirksam ⟨2030, 3, 14⟩ ⟨2030, 3, 12⟩ true true true = some ja ∧
    ladungWirksam ⟨2030, 3, 14⟩ ⟨2030, 3, 11⟩ false true false = some nein ∧
    ladungWirksam ⟨2030, 3, 14⟩ ⟨2030, 3, 11⟩ true false false = some nein := by decide +kernel

/-- § 30 Abs 5: Sieben Mitglieder: Vorsitz und vier weitere sind beschlussfähig, Vorsitz und drei weitere offen, Vorsitz und zwei nicht. -/
theorem beschlussfaehig_offen_bgld_jagd :
    beschlussfaehig 7 4 = some ja ∧ beschlussfaehig 7 3 = some offen ∧ beschlussfaehig 7 2 = some nein ∧ beschlussfaehig 7 7 = none := by
  decide

/-- § 30 Abs 3: Von sieben Mitgliedern genügen fünf, vier nicht; die Schwelle gilt für sämtliche Mitglieder, nicht für die Anwesenden. -/
theorem abwahl_zweidrittel :
    abgewaehlt 7 5 = some true ∧ abgewaehlt 7 4 = some false ∧ abgewaehlt 9 6 = some true ∧ abgewaehlt 7 8 = none := by decide

/-- § 30 Abs 6: Ein Drittel von sieben sind drei; ohne Verhandlungsgegenstand besteht keine Pflicht. -/
theorem verlangen_drittel :
    verlangenBindet 7 3 1 = true ∧ verlangenBindet 7 2 1 = false ∧ verlangenBindet 9 3 1 = true ∧ verlangenBindet 7 3 0 = false := by decide

/-- § 30 Abs 8: Angehörige bis zum zweiten Grad schließen aus, der dritte nicht. -/
theorem befangenheit_grad :
    ausgeschlossen false (some 2) = true ∧ ausgeschlossen false (some 3) = false ∧ ausgeschlossen false (some 0) = true ∧
    ausgeschlossen true none = true ∧ ausgeschlossen false none = false := by decide

/-- § 30 Abs 10: Bei Gleichstand entscheidet die Stimme der Obfrau oder des Obmannes. -/
theorem gleichstand_vorsitz_bgld_jagd :
    beschlossen 3 3 true = true ∧ beschlossen 3 3 false = false ∧ beschlossen 4 3 false = true ∧ beschlossen 3 4 true = false ∧
    beschlossen 0 0 true = false := by decide

/-- § 30 Abs 11: Beschluss am 4. März 2030: am 4. März 2033 noch, am 5. März nicht mehr. -/
theorem aufhebung_drei_jahre :
    aufhebungZulaessig ⟨2030, 3, 4⟩ ⟨2033, 3, 4⟩ = some true ∧ aufhebungZulaessig ⟨2030, 3, 4⟩ ⟨2033, 3, 5⟩ = some false ∧
    aufhebungZulaessig ⟨2016, 3, 4⟩ ⟨2018, 1, 1⟩ = none := by decide +kernel

/-- § 31 Abs 2 Z 1: zwei in Folge, nicht zwei mit einer besuchten Sitzung dazwischen. -/
theorem weigerung_in_folge :
    giltAlsWeigerung true [true, true] = ja ∧ giltAlsWeigerung true [true, false, true] = nein ∧
    giltAlsWeigerung true [false, true, true] = ja ∧ giltAlsWeigerung true [true] = nein ∧ giltAlsWeigerung false [true, true] = offen := by decide

/-- Anfechtung ab Dienstag, 5. März 2030: der 14. Tag ist der letzte. -/
example : anfechtungRechtzeitig ⟨2030, 3, 5⟩ ⟨2030, 3, 19⟩ none = some .ja ∧
    anfechtungRechtzeitig ⟨2030, 3, 5⟩ ⟨2030, 3, 20⟩ none = some .nein ∧
    stimmberechtigt true false ⟨1990, 1, 1⟩ ⟨2017, 4, 30⟩ = none := by decide +kernel

/-- § 30 Abs 1: Gehen die beiden Lesarten auseinander, ist die Sitzung offen. -/
example : ersteSitzungRechtzeitig ⟨2030, 3, 1⟩ ⟨2030, 3, 11⟩ ⟨2030, 3, 19⟩ = some .offen := by decide +kernel

end AustrianLawLean.BgldJagdG.Jagdausschuss
