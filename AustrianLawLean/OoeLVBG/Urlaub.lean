import AustrianLawLean.BgldLBG.Grab
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Erholungsurlaub (§§ 33 bis 35, 37, 41, 42, 45, 47 Abs 5 und § 70)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
26. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 33 (`LOO40000894`), § 34
(`LOO40017452`, seit 1. 1. 2017), § 35 (`LOO40015973`), § 37 (`LOO40015975`), § 41 (`LOO40015976`), § 42 (`LOO40022565`, seit 1. 8.
2021), § 45 (`LOO40025409`, seit 1. 10. 2024), § 47 (`LOO40016798`), § 70 (`LOO12006021`).

Zitate:
* **§ 33 Abs 2**: „Der Anspruch auf Erholungsurlaub entsteht in den ersten sechs Monaten des Dienstverhältnisses als
  Vertragsbediensteter mit Beginn des jeweiligen Kalendermonats im Ausmaß von je einem Zwölftel des jährlichen Ausmaßes.“
* **§ 34 Abs 1**: „200 Stunden bei Vollbeschäftigung“ (Dienstalter unter 25 Jahren); „240 Stunden bei Vollbeschäftigung“ (25 Jahre
  Dienstalter, oder „die das 51. Lebensjahr vollendet und mindestens zehn Jahre im bestehenden Dienstverhältnis zurückgelegt
  haben“).
* **§ 34 Abs 5**: „Stichtag für die Ermittlung des Urlaubsausmaßes ist jeweils der 30. September.“
* **§ 34 Abs 4**: „gebührt ein in diesem Kalenderjahr anfallender Erholungsurlaub, soweit er noch nicht verbraucht worden ist, in dem
  Ausmaß, das dem um die Dauer des Karenzurlaubs, der Außerdienststellung oder der Dienstfreistellung verkürzten Kalenderjahr
  entspricht.“
* **§ 35 Abs 2**: „um 16 Stunden“ (mindestens 10% und 20%), „um 24 Stunden“ (30%), „um 32 Stunden“ (40%), „um 40 Stunden“ (50%).
* **§ 35 Abs 3**: „Ein blinder Vertragsbediensteter hat jedenfalls Anspruch auf Erhöhung des Urlaubsausmaßes um 40 Stunden.“
* **§ 37 Abs 2**: „Einem Arbeitstag entsprechen acht Urlaubsstunden.“
* **§ 41 Abs 1**: „so findet bei einer länger als drei Kalendertage dauernden Erkrankung keine Anrechnung auf das Urlaubsausmaß statt.“
* **§ 42 Abs 1**: „Nach Ablauf von zwei Jahren ab dem Ende des Urlaubsjahres, in dem er entstanden ist, verfällt die Hälfte des noch
  nicht verbrauchten Urlaubsanspruchs, der Rest nach Ablauf von drei Jahren ab dem Ende des Urlaubsjahres, in dem er entstanden ist.“
* **§ 42 Abs 2**: „so wird der Verfallstermin um den Zeitraum der Karenz hinausgeschoben.“
* **§ 45 Abs 1**: „eine Ersatzleistung als Abgeltung für den der Dauer der Dienstzeit in diesem Kalenderjahr im Verhältnis zum
  gesamten Kalenderjahr entsprechenden Erholungsurlaub. Bereits verbrauchter Erholungsurlaub dieses Kalenderjahres ist auf das
  aliquote Urlaubsausmaß anzurechnen.“
* **§ 45 Abs 2**: „die aliquoten Sonderzahlungen (ein Sechstel des Betrags nach Z 1)“
* **§ 45 Abs 2a**: „im drittvorangegangenen Kalenderjahr das Zweifache der Wochendienstzeit, in den anderen Jahren das Vierfache der
  Wochendienstzeit“
* **§ 45 Abs 3**: „Eine Ersatzleistung gebührt nicht, wenn die oder der Vertragsbedienstete in ein öffentlich-rechtliches
  Dienstverhältnis zum Land übernommen wird.“
* **§ 45 Abs 4**: „Die Rückerstattung entfällt, wenn die bzw. der Vertragsbedienstete dem Dienstgeber mindestens sechs Monate vor dem
  Termin, an dem das Dienstverhältnis beendet wird, eine schriftliche Erklärung zur einvernehmlichen Beendigung oder Kündigung des
  Dienstverhältnisses übermittelt hat“
* **§ 70**: „Auf Ferien und Urlaub der Vertragslehrer ist anstelle der §§ 33 bis 45 dieses Landesgesetzes § 56 des
  Landeslehrer-Dienstrechtsgesetzes sinngemäß anzuwenden.“

## Geltungsbeginn

Jede Funktion mit Datum gibt vor ihrem Fassungsbeginn `none`:
* `jahresausmass` für Kalenderjahre vor 2017 (§ 34: bis 2014 in Werktagen; bis 2016 ein anderes Dienstalter).
* `verfall` für Urlaubsjahre vor 2012: Der Wortlaut des § 42 Abs 1 ist mit der Fassung am 31. 7. 2021 wortgleich; frühere Fassungen
  sind nicht gelesen.
* `rueckerstattung` für ein Ende vor dem 1. 8. 2021 (bis dahin „im Vorhinein … gemeldet“).
* `ersatzAusmass` für ein Ende vor dem 1. 10. 2024: Die frühere Fassung (LGBl. Nr. 76/2021) schloss die Ersatzleistung bei Auflösung
  auf Probe und unberechtigtem Austritt aus (LGBl. Nr. 79/2024). Bis 2021 war auch die Bemessungsbasis anders.
§ 88 Abs 3 (Neubemessung nach langer Krankheit vor dem Ende, Antrag bis 31. 12. 2021) ist eine abgelaufene Übergangsregel.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (‚Oö. LVBG §34‘, ‚§42‘, ‚§45‘ bei Justiz, VwGH und LVwG; Suchworte ‚Oö. LVBG‘ und
‚Oö. Landes-Vertragsbedienstetengesetz‘): nichts Einschlägiges gefunden. Zu §§ 34, 35, 41, 42 und 45 ergab auch die Suche in den Entscheidungstexten (‚Oö. LVBG‘)
nichts.

## Spannungen

### Verfall ohne Hinweis des Dienstgebers
**Art:** Unionsrecht

**Wortlaut:** § 42 Abs 1 und 1a Oö. LVBG: „Im Fall eines drohenden Urlaubsverfalls hat rechtzeitig in automationsunterstützter Form ein
entsprechender Hinweis zu erfolgen.“ (`LOO40022565`); eine Folge für den Verfall nennt der Text nicht.

**Rechtsprechung:** OGH 27. 6. 2023, 8 ObA 23/23z, RS0134421, zur Verjährung nach § 4 Abs 5 UrlG: »Der unionsrechtlich gesicherte
Urlaubsanspruch kann nicht verjähren, wenn der Arbeitgeber seiner Aufforderungs- und Hinweispflicht gegenüber dem Arbeitnehmer nicht
nachgekommen ist.« Die Übertragung auf den Verfall nach § 42 ist eine **Analogie**.

**Modell:** `verfall` gibt ohne Hinweis nach dem ersten Termin `none` (`verfall_grenzen`).

## Befunde

* **In den ersten sechs Monaten wächst der Urlaub monatlich** mit je einem Zwölftel (`erste_monate_grenzen`).
* **Der Geburtstag am 1. Oktober ist offen** (`lebensjahr_grenze`): Das 51. Lebensjahr endet dann mit Ablauf des Stichtags.
* **Verfall in zwei Schritten** (`verfall_grenzen`): mit erfolgtem Hinweis die Hälfte nach dem 31. 12. des zweiten, der Rest nach dem
  31. 12. des dritten Folgejahres (ohne Karenz).
* **Unberechtigter Austritt kürzt die Grundlage**, schließt die Ersatzleistung seit 1. 10. 2024 aber nicht mehr aus
  (`austritt_kuerzt`).

## Lesarten

* ‚Bei einem Dienstalter von 25 Jahren‘ als mindestens 25 vollendete Jahre am 30. September; das 51. Lebensjahr ist vollendet, wenn
  der 51. Geburtstag am oder vor dem 30. September liegt; liegt er am 1. Oktober, ist es offen (`lebensjahr_grenze`).
* Teile einer Stunde: Alle Ausmaße sind in Minuten gerechnet, Quotienten abgerundet; die Halbierung beim Verfall rundet den
  verfallenden Teil ab. Der Text regelt die Rundung nicht.
* Der Verfall tritt als bloßer Zeitablauf am rechnerischen Tag ein (keine Verschiebung am Wochenende): Mit dem Ablauf ist keine
  Handlung verbunden. Gegenlesart: § 903 ABGB.
* § 34 Abs 4: ‚soweit er noch nicht verbraucht worden ist‘ lässt die Kürzung des ganzen Anspruchs (Verbrauch danach abziehen)
  oder nur des unverbrauchten Teils zu (`kuerzungGesamt`, `kuerzungRest`); gehen sie auseinander, ist das Ergebnis offen.
* § 45 Abs 4: Die sechs Monate werden vom Tag der Erklärung vorwärts und vom Beendigungstag rückwärts gerechnet; gehen die beiden
  Zählweisen auseinander (Monatsende, freie Tage), ist das Ergebnis offen (`none`).
* § 45 Abs 1 und 2: Die Ersatzleistung ist die Bemessungsbasis des ganzen Jahresurlaubs mal dem Verhältnis der offenen Minuten zum
  vollen Ausmaß; der Geldwert der Basis ist Eingabe.

## Nicht modelliert

* Die COVID-19-Sondergesetze vom Frühjahr 2020 (Fristen) sind nicht berücksichtigt.
* § 2 (Anwendungsbereich): Das Gesetz gilt für privatrechtlich Bedienstete des Landes, aber etwa nicht für
  Landesvertragslehrpersonen, Land- und Forstarbeiter, Bedienstete mit vereinbartem Kollektivvertrag, Lehrlinge, Ferialkräfte
  und Praktikum (Abs 2 und 3); Beamtinnen und Beamte fallen nicht darunter. Die Funktionen setzen voraus, dass es gilt.
* § 33 Abs 1 und 2 Satz 2 und 3 (Entstehen ab dem siebten Monat): nur die Zwölftel der ersten sechs Monate.
* § 34 Abs 3 (Neuberechnung bei Änderung des Beschäftigungsausmaßes, doppelte Aliquotierung) und Abs 3a (Erhöhung durch den
  Dienstgeber): § 37 Abs 3 Z 2 ist als eine gleichbleibende Teilzeit gerechnet.
* § 34 Abs 6 (Berechnung des Dienstalters): Eingabe. § 35 Abs 1 Z 1 bis 4 sind Tatsachen (`grundlage`).
* §§ 36, 44, 46 (entfallen), §§ 38 bis 40, 43 (Übertritt, Verbrauch, Vorgriff, Unterbrechung).
* § 41 Abs 2 Satz 1 bis 3 im Einzelnen (Unverzüglichkeit, Zeugnis) als Wertung `pflichtenErfuellt`.
* Vertragslehrer (§ 70): `jahresausmass`, `verfall` und `ersatzAusmass` geben `none`; die reinen Rechenhilfen (`ersteMonate`,
  `nachKuerzung`, `keineAnrechnung`, `rueckerstattung`) setzen voraus, dass §§ 33 bis 45 gelten.
* § 45 Abs 2a für das drittvorangegangene Kalenderjahr (das Zweifache der Wochendienstzeit).
* § 45 Abs 4 letzter Satz und Nachsicht; Abs 5 (Ersatzleistung für frühere Jahre, Betragsermittlung), Abs 7 (Nachlass).
* § 45 Abs 6 (überwiegendes Beschäftigungsausmaß nach Teilzeit nach MSchG oder VKG).

Zuordnung der übrigen Stellen:

* @nicht-modelliert 10000420/p33/abs1: Grundsatz des Anspruchs; das Ausmaß steht in § 34.
* @nicht-modelliert 10000420/p33/abs2/satz2-5: Entstehen ab dem siebten Monat und in den Folgejahren; gerechnet sind nur die Zwölftel.
* @nicht-modelliert 10000420/p34/abs3: Neuberechnung bei Änderung des Beschäftigungsausmaßes (doppelte Aliquotierung).
* @nicht-modelliert 10000420/p34/abs3a: Erhöhung durch den Dienstgeber nach Ermessen.
* @nicht-modelliert 10000420/p34/abs6: Berechnung des Dienstalters; Eingabe.
* @nicht-modelliert 10000420/p37/abs1: Einheit des Urlaubs; das Modell rechnet in Minuten.
* @nicht-modelliert 10000420/p37/abs2: Umrechnung von Tagen und Samstagfeiertage.
* @nicht-modelliert 10000420/p37/abs3/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 10000420/p37/abs3/z1: verlängerter Dienstplan.
* @nicht-modelliert 10000420/p37/abs3/s1: Schlussteil zur Dienstfreistellung.
* @nicht-modelliert 10000420/p37/abs4: Anrechnung der Stunden nach Dienstplan beim Verbrauch.
* @nicht-modelliert 10000420/p41/abs2/satz1-3: Inhalt der Mitteilungs- und Nachweispflicht; das Ergebnis ist die Wertung `pflichtenErfuellt`.
* @nicht-modelliert 10000420/p41/abs2/satz5-6: weitere Regeln der Mitteilung; Teil der Wertung `pflichtenErfuellt`.
* @nicht-modelliert 10000420/p42/abs1a: Hinweispflicht; ihre Folge nennt der Text nicht (Eingabe `hinweisErfolgt`, siehe Spannungen).
* @nicht-modelliert 10000420/p45/abs5: Ersatzleistung für frühere Kalenderjahre: Betrag aus der damaligen Einstufung.
* @nicht-modelliert 10000420/p45/abs6: Beschäftigungsausmaß nach Teilzeit nach MSchG oder VKG.
* @nicht-modelliert 10000420/p45/abs7: Anfall an den Nachlass bzw. die Erben.
* @nicht-modelliert 10000420/p47/abs1: Sonderurlaub nach Ermessen.
* @nicht-modelliert 10000420/p47/abs2: Sonderurlaub.
* @nicht-modelliert 10000420/p47/abs3: Sonderurlaub.
* @nicht-modelliert 10000420/p47/abs4: Sonderurlaub.

-/

-- Modultabelle: §§ 33, 34, 35, 37, 41, 42, 45, 47 Abs 5, 70 Oö. LVBG (Urlaubsausmaß, Verfall, Ersatzleistung) | `erste_monate_grenzen`, `lebensjahr_grenze`, `verfall_grenzen`, `austritt_kuerzt`

namespace AustrianLawLean.OoeLVBG.Urlaub

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 34 Abs 5: Stichtag des Urlaubsausmaßes im Kalenderjahr.
@key 10000420/p34/abs5 -/
def stichtag (jahr : Nat) : Datum := ⟨jahr, 9, 30⟩

/-- § 34 Abs 1 Z 2 lit b: Ist das 51. Lebensjahr am Stichtag vollendet? Am 30. September selbst vollendet (Geburtstag 1. Oktober):
offen. -/
def vollendet51 (geburt : Datum) (jahr : Nat) : Wertung :=
  if Datum.le (Datum.plusJahre geburt 51) (stichtag jahr) then .ja
  else if Datum.plusJahre geburt 51 = Datum.folgetag (stichtag jahr) then .offen
  else .nein

/-- Geboren am 30. September 1975 ja, am 1. Oktober 1975 offen, am 2. Oktober nein (Stichtag 30. September 2026). -/
theorem lebensjahr_grenze :
    vollendet51 ⟨1975, 9, 30⟩ 2026 = .ja ∧ vollendet51 ⟨1975, 10, 1⟩ 2026 = .offen ∧
    vollendet51 ⟨1975, 10, 2⟩ 2026 = .nein := by decide

/-- § 34 Abs 1: Urlaubsausmaß bei Vollbeschäftigung in Minuten (200 oder 240 Stunden). `none`, wenn das Ergebnis an der offenen
Altersfrage hängt. `dienstalterJahre` und `jahreImDienstverhaeltnis` sind vollendete Jahre am Stichtag.
@key 10000420/p34/abs1 -/
def grundausmass (dienstalterJahre jahreImDienstverhaeltnis : Nat) (geburt : Datum) (jahr : Nat) : Option Nat :=
  if 25 ≤ dienstalterJahre then some 14400
  else if jahreImDienstverhaeltnis < 10 then some 12000
  else match vollendet51 geburt jahr with
    | .ja => some 14400
    | .nein => some 12000
    | .offen => none

/-- 25 Dienstjahre genügen allein; 51 Jahre nur mit zehn Jahren im Dienstverhältnis. -/
theorem grundausmass_grenzen :
    grundausmass 24 9 ⟨1960, 1, 1⟩ 2026 = some 12000 ∧ grundausmass 25 0 ⟨2000, 1, 1⟩ 2026 = some 14400 ∧
    grundausmass 24 10 ⟨1975, 9, 30⟩ 2026 = some 14400 ∧ grundausmass 24 10 ⟨1975, 10, 2⟩ 2026 = some 12000 ∧
    grundausmass 24 10 ⟨1975, 10, 1⟩ 2026 = none := by decide

/-- § 35 Abs 2 und 3: Erhöhung in Minuten. `grundlage` ist eine Voraussetzung des Abs 1 (Z 1 bis 4), `nachweisBisStichtag` der
Nachweis bis 30. September; ohne beides keine Erhöhung nach dem Grad. Blinden gebühren „jedenfalls“ 40 Stunden (Abs 3, Lesart:
ohne die Voraussetzungen des Abs 1). Ein Bescheid nach Abs 1 Z 3a reicht nur bis 49 Prozent. Welche Ziffer die Grundlage ist,
unterscheidet die Funktion nicht: `grad` ist der Grad aus der jeweiligen Grundlage.
@key 10000420/p35/abs1
@key 10000420/p35/abs2
@key 10000420/p35/abs3 -/
def erhoehung (grundlage nachweisBisStichtag blind : Bool) (grad : Nat) : Nat :=
  if blind then 2400
  else if !(grundlage && nachweisBisStichtag) then 0
  else if 50 ≤ grad then 2400 else if 40 ≤ grad then 1920 else if 30 ≤ grad then 1440
  else if 10 ≤ grad then 960 else 0

/-- Die Stufen 10, 30, 40 und 50%; ohne Nachweis nach dem Grad nichts, Blinde jedenfalls 40 Stunden. -/
theorem ooe_erhoehung_grenzen :
    erhoehung true true false 9 = 0 ∧ erhoehung true true false 10 = 960 ∧ erhoehung true true false 29 = 960 ∧
    erhoehung true true false 30 = 1440 ∧ erhoehung true true false 40 = 1920 ∧ erhoehung true true false 50 = 2400 ∧
    erhoehung true true true 10 = 2400 ∧ erhoehung true false false 80 = 0 ∧ erhoehung false true true 80 = 2400 ∧ erhoehung false false true 0 = 2400 := by decide

/-- Die für das Jahresausmaß nötigen Angaben. -/
structure Lage where
  /-- Kalenderjahr. -/
  jahr : Nat
  /-- Geburtstag. -/
  geburt : Datum
  /-- Dienstalter (§ 34 Abs 6) in vollendeten Jahren am 30. September. -/
  dienstalterJahre : Nat
  /-- Jahre im bestehenden Dienstverhältnis am 30. September. -/
  jahreImDienstverhaeltnis : Nat
  /-- Voraussetzung des § 35 Abs 1 Z 1 bis 4. -/
  grundlage : Bool
  /-- Nachweis bis zum Stichtag. -/
  nachweisBisStichtag : Bool
  /-- Blind (§ 35 Abs 3). -/
  blind : Bool
  /-- Grad der Behinderung in Prozent. -/
  grad : Nat
  /-- Beschäftigungsausmaß in Prozent der Vollbeschäftigung (gleichbleibend). -/
  beschaeftigungProzent : Nat
  /-- Vertragslehrer (§ 70)? -/
  lehrer : Bool
  /-- Bedienstete nach § 34c Oö. LGG bzw. § 48b Oö. GG 2001 (§ 47 Abs 5)? -/
  pflegeBedienstet : Bool
  /-- Jahre in einem pflegenden, therapeutischen oder diagnostischen Gesundheitsberuf, gleich bei welchem Dienstgeber. -/
  gesundheitsberufJahre : Nat

/-- § 47 Abs 5: 40 Stunden Zusatzurlaub in Gesundheitsberufen ab 2018: 15 Berufsjahre, das 43. Lebensjahr vor Beginn des
Urlaubsjahres vollendet, noch keine 240 Stunden nach § 34 (Lesart: ohne die Erhöhung nach § 35).
@key 10000420/p47/abs5 -/
def zusatzurlaub (l : Lage) (grund : Nat) : Nat :=
  if l.pflegeBedienstet ∧ 15 ≤ l.gesundheitsberufJahre ∧ 2018 ≤ l.jahr ∧ grund < 14400 ∧
    Datum.le (Datum.plusJahre l.geburt 43) ⟨l.jahr, 1, 1⟩ then 2400 else 0

/-- §§ 34, 35, 37 Abs 3 Z 2, 47 Abs 5: Jahresausmaß in Minuten. `none` vor 2017, für Vertragslehrer (§ 70), bei offener Altersfrage
bei einem Beschäftigungsausmaß über 100 Prozent und bei einem Grad der Behinderung über 100 Prozent.
@key 10000420/p37/abs3/z2
@key 10000420/p70 -/
def jahresausmass (l : Lage) : Option Nat :=
  if l.jahr < 2017 || l.lehrer || decide (100 < l.beschaeftigungProzent) || decide (100 < l.grad) then none
  else (grundausmass l.dienstalterJahre l.jahreImDienstverhaeltnis l.geburt l.jahr).map fun g =>
    (g + erhoehung l.grundlage l.nachweisBisStichtag l.blind l.grad + zusatzurlaub l g) * l.beschaeftigungProzent / 100

/-- Muster: Vollzeit, 30 Jahre alt, 2026. -/
def musterLage : Lage :=
  { jahr := 2026, geburt := ⟨1996, 5, 1⟩, dienstalterJahre := 5, jahreImDienstverhaeltnis := 3, grundlage := false,
    nachweisBisStichtag := false, blind := false, grad := 0, beschaeftigungProzent := 100, lehrer := false,
    pflegeBedienstet := false, gesundheitsberufJahre := 0 }

/-- Vollzeit 200 Stunden, Halbzeit 100, mit 50% Behinderung 240; für Lehrer und vor 2017 keine Antwort. -/
theorem jahresausmass_beispiele :
    jahresausmass musterLage = some 12000 ∧
    jahresausmass { musterLage with beschaeftigungProzent := 50 } = some 6000 ∧
    jahresausmass { musterLage with grundlage := true, nachweisBisStichtag := true, grad := 50 } = some 14400 ∧
    jahresausmass { musterLage with lehrer := true } = none ∧
    jahresausmass { musterLage with jahr := 2016 } = none ∧ jahresausmass { musterLage with grad := 101 } = none ∧
    jahresausmass { musterLage with beschaeftigungProzent := 101 } = none := by decide

/-- Zusatzurlaub ab 15 Berufsjahren, wenn das 43. Lebensjahr am 1. Jänner vollendet ist, halbiert bei Halbzeit. -/
theorem zusatzurlaub_grenzen :
    jahresausmass { musterLage with pflegeBedienstet := true, gesundheitsberufJahre := 15, geburt := ⟨1983, 1, 1⟩ } = some 14400 ∧
    jahresausmass { musterLage with pflegeBedienstet := true, gesundheitsberufJahre := 15, geburt := ⟨1983, 1, 2⟩ } = some 12000 ∧
    jahresausmass { musterLage with pflegeBedienstet := true, gesundheitsberufJahre := 14, geburt := ⟨1983, 1, 1⟩ } = some 12000 ∧
    jahresausmass
      { musterLage with pflegeBedienstet := true, gesundheitsberufJahre := 15, geburt := ⟨1983, 1, 1⟩, beschaeftigungProzent := 50 }
      = some 7200 := by decide

/-- Lesart zu § 47 Abs 5: Die 240 Stunden werden ohne die Erhöhung nach § 35 gemessen. Mit 50 Prozent Behinderung kommen daher
beide dazu (280 Stunden); zählte die Erhöhung mit, wären es 240. -/
theorem zusatzurlaub_neben_behinderung :
    jahresausmass
      { musterLage with pflegeBedienstet := true, gesundheitsberufJahre := 15, geburt := ⟨1983, 1, 1⟩, grundlage := true, nachweisBisStichtag := true, grad := 50 }
      = some 16800 := by decide

/-- § 33 Abs 2 Satz 1 und § 34 Abs 2: in den ersten sechs Monaten angewachsene Minuten; `begonneneMonate` sind die begonnenen
Kalendermonate des Dienstverhältnisses, `ausmass` das jährliche ohne § 35 (§ 33 Abs 3). Ab dem siebten und bei keinem
begonnenen Monat: `none`.
@key 10000420/p33/abs2/satz1
@key 10000420/p33/abs3
@key 10000420/p34/abs2 -/
def ersteMonate (begonneneMonate ausmass : Nat) : Option Nat :=
  if 6 < begonneneMonate || begonneneMonate = 0 then none else some (begonneneMonate * ausmass / 12)

/-- 200 Stunden: erster Monat 16 Stunden 40 Minuten, sechster 100 Stunden, ab dem siebten anderer Satz. -/
theorem erste_monate_grenzen :
    ersteMonate 1 12000 = some 1000 ∧ ersteMonate 6 12000 = some 6000 ∧ ersteMonate 7 12000 = none ∧
    ersteMonate 3 14400 = some 3600 ∧ ersteMonate 0 12000 = none := by decide

/-- § 34 Abs 4, erste Lesart: Der ganze Anspruch wird anteilig nach den übrigen Tagen gekürzt, davon geht das Verbrauchte ab.
Ergebnis: noch offene Minuten, abgerundet. -/
def kuerzungGesamt (ausmass karenzTage jahresTage verbraucht : Nat) : Nat :=
  ausmass * (jahresTage - karenzTage) / jahresTage - verbraucht

/-- § 34 Abs 4, zweite Lesart: Nur der noch nicht verbrauchte Teil wird anteilig gekürzt (abgerundet). -/
def kuerzungRest (ausmass karenzTage jahresTage verbraucht : Nat) : Nat :=
  (ausmass - verbraucht) * (jahresTage - karenzTage) / jahresTage

/-- § 34 Abs 4: noch offene Minuten eines Kalenderjahres mit `karenzTage` Karenz(urlaub), Außerdienststellung oder gänzlicher
Dienstfreistellung. Der Wortlaut („soweit er noch nicht verbraucht worden ist“) trägt beide Lesarten: Stimmen sie überein, steht
das Ergebnis fest, sonst ist es offen (`none`). `none` auch bei unmöglichen Eingaben (mehr verbraucht als Anspruch, mehr Tage als
das Jahr hat, Jahr ohne 365 oder 366 Tage).
@key 10000420/p34/abs4 -/
def nachKuerzung (ausmass karenzTage jahresTage verbraucht : Nat) : Option Nat :=
  if ausmass < verbraucht ∨ jahresTage < karenzTage ∨ (jahresTage ≠ 365 ∧ jahresTage ≠ 366) then none else
  let a := kuerzungGesamt ausmass karenzTage jahresTage verbraucht
  if a = kuerzungRest ausmass karenzTage jahresTage verbraucht then some a else none

/-- Ohne Karenz oder ohne Verbrauch stimmen beide Lesarten; mit beidem gehen sie auseinander (hier 0 gegen rund 1356 Minuten).
Eine Rückforderung ordnet Abs 4 nicht an. -/
theorem ooe_karenz_beispiele :
    nachKuerzung 12000 0 365 0 = some 12000 ∧ nachKuerzung 14600 73 365 0 = some 11680 ∧
    nachKuerzung 14600 73 365 1000 = none ∧ kuerzungGesamt 14600 73 365 1000 = 10680 ∧ kuerzungRest 14600 73 365 1000 = 10880 ∧
    nachKuerzung 12000 365 365 0 = some 0 ∧ nachKuerzung 12000 200 365 9000 = none ∧ kuerzungGesamt 12000 200 365 9000 = 0 ∧
    kuerzungRest 12000 200 365 9000 = 1356 ∧ nachKuerzung 12000 0 365 9000 = some 3000 ∧
    nachKuerzung 12000 0 365 12001 = none ∧ nachKuerzung 12000 0 365 12000 = some 0 ∧ nachKuerzung 12000 367 366 0 = none ∧
    nachKuerzung 12000 366 366 0 = some 0 ∧ nachKuerzung 12000 0 364 0 = none := by decide

/-- § 41 Abs 1 bis 4: Wird eine Erkrankung oder ein Unfall während des Urlaubs nicht auf den Urlaub angerechnet?
`tage` sind Kalendertage der Dienstunfähigkeit. `pflichtenErfuellt`: Mitteilung und Zeugnis (Abs 2); `erwerbUrsaechlich`: dem
Erholungszweck widersprechende Erwerbstätigkeit und ursächlich (Abs 3).
@key 10000420/p41/abs1
@key 10000420/p41/abs2/satz4
@key 10000420/p41/abs3
@key 10000420/p41/abs4 -/
def keineAnrechnung (tage : Nat) (vorsatzOderGrobFahrlaessig : Bool) (pflichtenErfuellt : Wertung) (erwerbUrsaechlich : Bool) :
    Wertung :=
  if tage ≤ 3 ∨ vorsatzOderGrobFahrlaessig ∨ erwerbUrsaechlich then .nein else pflichtenErfuellt

/-- Drei Tage zählen auf den Urlaub, ab dem vierten nicht; grobe Fahrlässigkeit und ursächliche Erwerbstätigkeit schaden. -/
theorem krank_im_urlaub :
    keineAnrechnung 3 false .ja false = .nein ∧ keineAnrechnung 4 false .ja false = .ja ∧
    keineAnrechnung 4 false .nein false = .nein ∧ keineAnrechnung 4 true .ja false = .nein ∧
    keineAnrechnung 4 false .ja true = .nein ∧ keineAnrechnung 4 false .offen false = .offen := by decide

/-- § 42 Abs 1 und 2: letzter Tag, an dem die erste Hälfte bzw. der Rest noch besteht. Karenzen nach MSchG oder VKG schieben die
Termine hinaus: `karenzErste` sind die Karenztage, die vor dem ersten Verfallstermin liegen (sie schieben beide Termine),
`karenzDanach` die zwischen erstem und zweitem (nur der zweite). Schon Verfallenes lebt nicht auf. `none` für Urlaubsjahre vor 2012.
@key 10000420/p42/abs1
@key 10000420/p42/abs2 -/
def verfallTermine (urlaubsjahr karenzErste karenzDanach : Nat) : Option (Datum × Datum) :=
  if urlaubsjahr < 2012 then none
  else some (Datum.plusTage ⟨urlaubsjahr + 2, 12, 31⟩ karenzErste,
    Datum.plusTage ⟨urlaubsjahr + 3, 12, 31⟩ (karenzErste + karenzDanach))

/-- Noch nicht verfallene Minuten eines Urlaubsjahres am Tag `am`. `offen` ist der vor dem ersten Verfallstermin unverbrauchte
Rest; der Stand nach dem ersten Termin darf nicht eingesetzt werden, sonst würde ein zweites Mal halbiert (Karenztage wie bei
`verfallTermine`). `none` für Vertragslehrer (§ 70) und wenn nach dem ersten Termin kein Hinweis nach Abs 1a erfolgt ist (siehe
Spannungen). -/
def verfall (lehrer hinweisErfolgt : Bool) (urlaubsjahr karenzErste karenzDanach offen : Nat) (am : Datum) : Option Nat :=
  if lehrer then none
  else (verfallTermine urlaubsjahr karenzErste karenzDanach).bind fun (erste, zweite) =>
    if Datum.le am erste then some offen
    else if !hinweisErfolgt then none
    else if Datum.le am zweite then some (offen - offen / 2)
    else some 0

/-- Urlaub 2026: am 31. 12. 2028 noch ganz, ab 1. 1. 2029 die Hälfte, ab 1. 1. 2030 nichts; 10 Tage Karenz vor dem ersten Termin
schieben hinaus, eine Karenz danach nur den zweiten Termin. -/
theorem verfall_grenzen :
    verfall false true 2026 0 0 6000 ⟨2028, 12, 31⟩ = some 6000 ∧ verfall false true 2026 0 0 6000 ⟨2029, 1, 1⟩ = some 3000 ∧
    verfall false true 2026 0 0 6000 ⟨2029, 12, 31⟩ = some 3000 ∧ verfall false true 2026 0 0 6000 ⟨2030, 1, 1⟩ = some 0 ∧
    verfall false true 2026 10 0 6000 ⟨2029, 1, 10⟩ = some 6000 ∧ verfall false true 2026 10 0 6000 ⟨2029, 1, 11⟩ = some 3000 ∧
    verfall false true 2026 0 365 6000 ⟨2029, 6, 30⟩ = some 3000 ∧ verfall false true 2026 0 365 6000 ⟨2030, 6, 30⟩ = some 3000 ∧
    verfall false true 2011 0 0 6000 ⟨2012, 1, 1⟩ = none ∧ verfall true true 2026 0 0 6000 ⟨2028, 1, 1⟩ = none ∧
    verfall false false 2026 0 0 6000 ⟨2028, 12, 31⟩ = some 6000 ∧ verfall false false 2026 0 0 6000 ⟨2029, 1, 1⟩ = none := by
  decide +kernel

/-- Art des Endes für die Ersatzleistung. -/
inductive Ende where
  /-- Unberechtigter vorzeitiger Austritt (Abs 2a). -/
  | unberechtigterAustritt
  /-- Übernahme in ein öffentlich-rechtliches Dienstverhältnis zum Land (Abs 3). -/
  | uebernahme
  /-- Jedes andere Ende. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 45 Abs 1, 2a und 3: offene Minuten und die Vergleichsgröße (volles Ausmaß) für die Ersatzleistung des Austrittsjahres.
`dienstTage` sind die Tage des Dienstverhältnisses im Kalenderjahr; mehr, als bis zum `endeTag` vergangen sind, ergibt `none`. Beim unberechtigten Austritt tritt das Vierfache der
Wochendienstzeit an die Stelle des Jahresurlaubs (das Zweifache im drittvorangegangenen Jahr betrifft nur frühere Jahre und ist
nicht gerechnet). `none` vor dem 1. Oktober 2024 und für Vertragslehrer (§ 70). Das zweite Ergebnis ist das volle Ausmaß, auf das
sich die Bemessungsbasis des ganzen Jahresurlaubs bezieht.
@key 10000420/p45/abs1
@key 10000420/p45/abs2a
@key 10000420/p45/abs3 -/
def ersatzAusmass (lehrer : Bool) (endeTag : Datum) (art : Ende) (ausmass wochenMinuten dienstTage verbraucht : Nat) :
    Option (Nat × Nat) :=
  let jahresTage := if Datum.schaltjahr endeTag.jahr then 366 else 365
  if lehrer || Datum.lt endeTag ⟨2024, 10, 1⟩ || decide (Datum.tageVorMonat endeTag.jahr endeTag.monat + endeTag.tag < dienstTage) then
    none
  else match art with
    | .uebernahme => some (0, ausmass)
    | .sonstiges => some (ausmass * dienstTage / jahresTage - verbraucht, ausmass)
    | .unberechtigterAustritt => some (4 * wochenMinuten * dienstTage / jahresTage - verbraucht, ausmass)

/-- § 45 Abs 2: die Ersatzleistung in Cent: Bemessungsbasis des ganzen Jahresurlaubs mal offene Minuten durch volles Ausmaß.
@key 10000420/p45/abs2 -/
def ersatzCent (basisCent offen voll : Nat) : Nat := basisCent * offen / voll

/-- § 45 Abs 2 Z 1 bis 4: Bemessungsbasis aus Bezug samt Zulagen, einem Sechstel davon, Kinderbeihilfe und Nebengebühren. Alle Beträge sind die für den Zeitraum des ganzen Jahresurlaubs.
@key 10000420/p45/abs2 -/
def bemessungsbasis (bezugCent kinderbeihilfeCent nebenCent : Nat) : Nat :=
  bezugCent + bezugCent / 6 + kinderbeihilfeCent + nebenCent

/-- Halbes Jahr, 200 Stunden, 40 Stunden verbraucht: 60 Stunden offen; beim unberechtigten Austritt zählen nur vier
Wochendienstzeiten (160 Stunden), davon die Hälfte. Vor dem 1. 10. 2024 gibt das Modell nichts an. -/
theorem austritt_kuerzt :
    ersatzAusmass false ⟨2026, 6, 30⟩ .sonstiges 12000 2400 181 2400 = some (3550, 12000) ∧
    ersatzAusmass false ⟨2026, 6, 30⟩ .unberechtigterAustritt 12000 2400 181 2400 = some (2360, 12000) ∧
    ersatzAusmass false ⟨2026, 6, 30⟩ .sonstiges 12000 2400 182 2400 = none ∧
    ersatzAusmass false ⟨2026, 6, 30⟩ .uebernahme 12000 2400 181 0 = some (0, 12000) ∧
    ersatzAusmass false ⟨2024, 9, 30⟩ .sonstiges 12000 2400 273 0 = none ∧
    ersatzAusmass true ⟨2026, 6, 30⟩ .sonstiges 12000 2400 181 0 = none ∧
    ersatzCent (bemessungsbasis 300000 0 0) 3000 12000 = 87500 := by decide

/-- § 45 Abs 4: Muss zu viel verbrauchter Urlaub zurückerstattet werden? Nein, wenn das Ende infolge Berufsunfähigkeit oder
Invalidität eintritt oder die schriftliche Erklärung mindestens sechs Monate vor dem Beendigungstag übermittelt wurde. `zuViel` in
Minuten; `erklaerungAm` ist `none`, wenn keine Erklärung übermittelt wurde (etwa Kündigung durch den Dienstgeber oder
Entlassung). Die Nachsicht aus besonderen Gründen ist nicht gerechnet. `none` für ein Ende vor dem 1. August 2021 (andere Fassung) und
wenn die Zählweisen der rückwärts gerechneten Frist auseinandergehen (`BgldLBG.Grab.mindestensMonateVor`: Monatsende, freie Tage).
@key 10000420/p45/abs4 -/
def rueckerstattung (zuViel : Nat) (erklaerungAm : Option Datum) (endeTag : Datum) (berufsunfaehigkeit : Bool) : Option Nat :=
  if Datum.lt endeTag ⟨2021, 8, 1⟩ then none
  else if berufsunfaehigkeit then some 0
  else match erklaerungAm with
    | none => some zuViel
    | some am => match AustrianLawLean.BgldLBG.Grab.mindestensMonateVor 6 am endeTag with
      | .ja => some 0
      | .nein => some zuViel
      | .offen => none

/-- Erklärung am 30. Juni bei Ende am 31. Dezember genügt, am 1. Juli nicht; ohne Erklärung ist zu erstatten. -/
theorem ooe_sechs_monate_grenze :
    rueckerstattung 480 (some ⟨2026, 6, 30⟩) ⟨2026, 12, 31⟩ false = some 0 ∧
    rueckerstattung 480 (some ⟨2026, 7, 1⟩) ⟨2026, 12, 31⟩ false = some 480 ∧
    rueckerstattung 480 (some ⟨2026, 7, 1⟩) ⟨2026, 12, 31⟩ true = some 0 ∧
    rueckerstattung 480 none ⟨2026, 12, 31⟩ false = some 480 ∧ rueckerstattung 480 none ⟨2026, 12, 31⟩ true = some 0 ∧
    rueckerstattung 480 (some ⟨2021, 1, 1⟩) ⟨2021, 7, 31⟩ false = none ∧ rueckerstattung 480 none ⟨2021, 7, 31⟩ false = none ∧
    rueckerstattung 480 (some ⟨2024, 7, 1⟩) ⟨2024, 12, 31⟩ false = none := by decide +kernel

example : jahresausmass { musterLage with jahr := 2017 } = some 12000 ∧ jahresausmass { musterLage with jahr := 2016 } = none ∧
    jahresausmass { musterLage with grad := 100 } = some 12000 ∧
    jahresausmass { musterLage with beschaeftigungProzent := 101 } = none := by decide
example : rueckerstattung 480 none ⟨2021, 8, 1⟩ false = some 480 := by decide +kernel

end AustrianLawLean.OoeLVBG.Urlaub
