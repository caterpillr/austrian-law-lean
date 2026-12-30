import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärnten: Kärntner Wirtschaftsförderungsgesetz (K-WFG), Rückforderung mit Verzinsung (§ 9) und Zustimmung der Landesregierung (§ 35 Abs 3 lit a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000161, geltende Fassung am 30. Dezember 2026 (LGBl. Nr. 6/1993).
Dokumentnummern: § 9 `LKT12002530` (seit 15. April 1993, keine spätere Änderung im RIS); § 35 `LKT40020086` (ab 1. Jänner 2025),
davor `LKT40010737` (4. Mai 2016 bis 31. Dezember 2024). Die Schwelle von 750 000 Euro steht in beiden Fassungen gleich.
Die Fassung vor dem 4. Mai 2016 ist nicht gelesen: `zustimmungErforderlichAm` gibt dafür `none`.

Wortlaut, auf den sich die Sätze stützen:
* § 9 Abs 1: „mit 4 Prozent über dem Basiszinssatz, mindestens aber mit dem Referenzzinssatz, zu verzinsen sind, wenn,“ und die
  Buchstaben a) (über wesentliche Umstände nicht oder unvollständig unterrichtet), b) (Verschulden: Maßnahme nicht rechtzeitig
  durchgeführt) und c) (widmungswidrige Verwendung, Auflagen nicht eingehalten, Berichte oder Nachweise nicht erbracht).
* § 35 Abs 3: „Der Fonds hat vor Zusicherung der Förderung … die Zustimmung der Landesregierung einzuholen“, a) „zu Einzelförderungen, die
  einen Förderungsbetrag von 750.000 Euro überschreiten“; b) zu Förderungen an ein Mitglied oder Ersatzmitglied eines Organs des Fonds;
  c) bei einem sonstigen Befangenheitsgrund nach § 20 Abs 2.

## Annahmen (Lesarten)

* „4 Prozent über dem Basiszinssatz“ sind vier Prozentpunkte über dem Basiszinssatz (Basis + 4), kein Zuschlag von vier Prozent des Basiszinssatzes.
* Zinssätze in Hundertstel Prozentpunkten (400 = 4 Prozent, 750 = 7,50 Prozent), mit Vorzeichen (`Int`), weil der Basiszinssatz negativ sein kann. Der Basiszinssatz ist eine Eingabe in dieser Einheit:
  sein Lauf nach § 9 Abs 2 und 3 (Diskontsatz 31. Dezember 1998, Verordnung der Landesregierung, Veränderungen unter 0,5 Prozentpunkten
  bleiben außer Betracht) ist nicht nachgerechnet.
* Die drei Buchstaben des § 9 Abs 1 (a: nicht oder unvollständig unterrichtet; b: Maßnahme durch Verschulden nicht rechtzeitig oder nicht zumutbar durchgeführt; c: widmungswidrige Verwendung, Auflagen, Berichte oder Nachweise nicht erfüllt) sind Wertungen (`Wertung`), je ohne Voreinstellung. Ein Fehlen des Tatbestands ist `nein`, nur wenn
  alle drei feststehend `nein` sind.
* Beträge in Cent (75 000 000 Cent = 750 000 Euro). „Überschreiten“ heißt: mehr als die Schwelle; genau 750 000 Euro überschreiten die Schwelle nicht.
* Lit a des § 35 Abs 3 allein beantwortet die Zustimmungsfrage nicht; lit b und lit c sind Wertungseingaben.

## Rechtsprechung

RIS-Suche am 30. Dezember 2026: Titelsuche bei Vwgh, Lvwg und Vfgh sowie eine Volltextsuche beim Lvwg
(‚K-WFG Rückforderung Verzinsung‘) ohne Treffer; die Volltextsuche beim Vfgh zur Zustimmung der Landesregierung ergab nur UA 5/2015
(Untersuchungsausschuss, nicht zu § 35 gelesen). Keine Rechtssätze eingebunden.

## Befunde

* Der Satz des § 9 Abs 1 ist nie niedriger als der Referenzzinssatz und nie niedriger als der Basiszinssatz plus vier Prozentpunkte
  (`verzinsung_mindestens_referenz`, `verzinsung_mindestens_basis_plus_vier`). Welcher Wert gilt, hängt an der Eingabe. Beginn der Verzinsung ist
  der Tag der Auszahlung der Fondsmittel; das Modell rechnet keinen Zeitraum, nur den Zinssatz.
* Die Zustimmung nach § 35 Abs 3 lit a hängt an der Betragsgrenze, die Schwelle selbst zählt nicht mit: bei 750 000 Euro nein, bei 750 000,01 Euro ja
  (`zustimmung_genau_schwelle_nein`, `zustimmung_ueber_schwelle_ja`). Eine Förderung an ein Organmitglied (lit b) bleibt davon unberührt.

## Nicht modelliert

* § 9 Abs 2 und 3: Lauf des Basiszinssatzes und die 0,5-Prozentpunkte-Schwelle (Eingabe, siehe oben).
* § 9 Abs 1 Satz 1 Vorbehalt bei der Gewährung und die Frage, ob der Fonds ihn tatsächlich ausgesprochen hat.
* § 9 Abs 1: Rückerstattung und vorzeitige Fälligkeit nach Kündigung (Rechtsfolge neben der Verzinsung) sowie die Zeit der Verzinsung.
* § 35 Abs 3 Zeitpunkt „vor Zusicherung der Förderung“ und die Vorlage einer Stellungnahme zum Förderungsfall (Verfahrensschritte, keine Frist).
* § 35 Abs 3 lit b und c: Mitglieder der Fondsorgane und Befangenheit (§ 20 Abs 2) als Eingaben, nicht als eigene Rechtsfrage. Die Zustimmungsregel wird nicht daraus abgeleitet, ob die Förderung tatsächlich zugesagt wurde.
* § 35 Abs 1, 2, 2a, 4 und 8 (Ziele, Leitlinien, Richtlinien, Weisungen, Evaluierung), § 36 (Landesaufsicht, Fristen des Einspruchs),
  § 33 (Voranschlag bis 30. November, Jahresabschluss bis 31. März): Organisation des Fonds, nicht in diesem Modul.
* Die Fassung vor dem 4. Mai 2016 sind nicht gelesen. Eine Übergangsregel im Anhang des Gesetzes (Zeile „Bis zum Ablauf des 31. Dezember 2001 tritt in § 35 Abs. 3 lit. a … an die Stelle des Betrages … zehn Millionen Schilling“) ist abgelaufen; ihre genaue Fundstelle (Art. der Novelle) ist im Volltext nicht eindeutig zugeordnet.

## Geltungsbeginn

§ 9 gilt seit 15. April 1993 unverändert. § 35 Abs 3 lit a gilt in der heutigen Fassung seit 1. Jänner 2025 mit derselben Schwelle wie seit
4. Mai 2016. Für Tage davor gibt `zustimmungErforderlichAm` `none`.
-/

namespace AustrianLawLean.KrntWFG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 9 Abs 1: Verzinsung der rückzuerstattenden Förderung -/

/-- Verzinsung nach § 9 Abs 1 Satz 1 in Hundertstel Prozentpunkten: Basiszinssatz plus 4 Prozentpunkte, mindestens der Referenzzinssatz. -/
def verzinsung (basis referenz : Int) : Int := max (basis + 400) referenz

/-- Die Verzinsung ist nie niedriger als der Referenzzinssatz. -/
theorem verzinsung_mindestens_referenz (basis referenz : Int) : referenz ≤ verzinsung basis referenz :=
  Int.le_max_right _ _

/-- Die Verzinsung ist nie niedriger als der Basiszinssatz plus vier Prozentpunkte. -/
theorem verzinsung_mindestens_basis_plus_vier (basis referenz : Int) : basis + 400 ≤ verzinsung basis referenz :=
  Int.le_max_left _ _

/-- Beispiel: Basiszinssatz 3,50 Prozent (350), Referenzzinssatz 2,00 Prozent (200): es gelten 7,50 Prozent (750). -/
theorem beispiel_verzinsung_basis_gilt : verzinsung 350 200 = 750 := by decide

/-- Beispiel: Basiszinssatz 0, Referenzzinssatz 5 Prozent (500): die Untergrenze greift, 5 Prozent. -/
theorem beispiel_verzinsung_referenz_gilt : verzinsung 0 500 = 500 := by decide

/-- Beispiel: negativer Basiszinssatz -0,62 Prozent (-62), Referenzzinssatz 0: es gelten 3,38 Prozent (338). -/
theorem beispiel_verzinsung_negativ : verzinsung (-62) 0 = 338 := by decide

/-- § 9 Abs 1 Buchstaben a bis c: der Vorbehalt der Verzinsung greift, wenn einer der drei Fälle vorliegt. -/
def verzinsungAusgeloest (a b c : Wertung) : Wertung := Wertung.oder a (Wertung.oder b c)

/-- Ein feststehender Fall in Buchstabe a genügt. -/
theorem ausgeloest_bei_a (b c : Wertung) : verzinsungAusgeloest ja b c = ja := rfl

/-- Ein feststehender Fall in Buchstabe b genügt. -/
theorem ausgeloest_bei_b (a c : Wertung) : verzinsungAusgeloest a ja c = ja := by
  cases a <;> rfl

/-- Ein feststehender Fall in Buchstabe c genügt. -/
theorem ausgeloest_bei_c (a b : Wertung) : verzinsungAusgeloest a b ja = ja := by
  cases a <;> cases b <;> rfl

/-- Beispiel: nur Buchstabe c feststehend ja: der Vorbehalt greift. -/
theorem beispiel_ausgeloest_c : verzinsungAusgeloest nein nein ja = ja := rfl

/-- Beispiel: alle drei Buchstaben feststehend nein, dann kein Vorbehalt. -/
theorem beispiel_ausgeloest_nein : verzinsungAusgeloest nein nein nein = nein := rfl

/-- Beispiel: keiner feststehend, aber b offen: offen, nicht nein. -/
theorem beispiel_ausgeloest_offen : verzinsungAusgeloest nein offen nein = offen := rfl

/-! ## § 35 Abs 3: Zustimmung der Landesregierung vor der Zusicherung -/

/-- Schwelle des § 35 Abs 3 lit a in Cent (750 000 Euro). -/
def zustimmungsschwelleCent : Nat := 75000000

/-- Buchstabe a: der Förderungsbetrag überschreitet die Schwelle (strikt). -/
def zustimmungLitA (betragCent : Nat) : Wertung :=
  if zustimmungsschwelleCent < betragCent then ja else nein

/-- § 35 Abs 3: Zustimmung nötig nach Buchstabe a, b oder c. -/
def zustimmungErforderlich (betragCent : Nat) (organ befangen : Wertung) : Wertung :=
  Wertung.oder (zustimmungLitA betragCent) (Wertung.oder organ befangen)

/-- Fassung ab 4. Mai 2016 (`LKT40010737`, `LKT40020086`); davor nicht gelesen. -/
def zustimmungErforderlichAm (stichtag : Datum) (betragCent : Nat) (organ befangen : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2016, 5, 4⟩ then none else some (zustimmungErforderlich betragCent organ befangen)

/-- Genau 750 000 Euro überschreiten die Schwelle nicht. -/
theorem zustimmung_genau_schwelle_nein : zustimmungLitA 75000000 = nein := by decide

/-- 750 000,01 Euro überschreiten die Schwelle. -/
theorem zustimmung_ueber_schwelle_ja : zustimmungLitA 75000001 = ja := by decide

/-- Beispiel: Förderung über der Schwelle, kein Organmitglied, kein Befangenheitsgrund: Zustimmung nötig. -/
theorem beispiel_zustimmung_ja : zustimmungErforderlich 80000000 nein nein = ja := by decide

/-- Beispiel: nur lit c feststehend ja (Befangenheit): Zustimmung nötig, auch unter der Schwelle. -/
theorem beispiel_zustimmung_befangen : zustimmungErforderlich 0 nein ja = ja := by decide

/-- Beispiel: nur lit b feststehend ja: Zustimmung nötig, auch unter der Schwelle. -/
theorem beispiel_zustimmung_organ : zustimmungErforderlich 0 ja nein = ja := by decide

/-- Beispiel: lit a nein, lit b offen: offen, nicht nein. -/
theorem beispiel_zustimmung_offen : zustimmungErforderlich 75000000 offen nein = offen := by decide

/-- Beispiel: alle drei feststehend nein: keine Zustimmung nach § 35 Abs 3. -/
theorem beispiel_zustimmung_nein : zustimmungErforderlich 0 nein nein = nein := by decide

/-- Der Betrag wächst nur nach oben: wer über der Schwelle liegt, bleibt über ihr. -/
theorem zustimmung_litA_monoton {x y : Nat} (h : x ≤ y) (hx : zustimmungLitA x = ja) :
    zustimmungLitA y = ja := by
  unfold zustimmungLitA zustimmungsschwelleCent at *
  split at hx
  · rename_i h1
    have h2 : 75000000 < y := Nat.lt_of_lt_of_le h1 h
    simp [h2]
  · contradiction

/-- Beispiel für die Monotonie: 800 000 Euro sind über der Schwelle, also auch 900 000 Euro. -/
theorem beispiel_zustimmung_litA_monoton : zustimmungLitA 90000000 = ja :=
  zustimmung_litA_monoton (x := 80000000) (y := 90000000) (by decide) (by decide)

/-- Beispiel Stichtag: vor 4. Mai 2016 nicht gelesen, danach gilt der Wortlaut. -/
theorem beispiel_zustimmung_stichtag_vorher : zustimmungErforderlichAm ⟨2015, 1, 1⟩ 80000000 nein nein = none := by decide

/-- Grenztag: am 3. Mai 2016 gilt noch die vorige Fassung (`none`). -/
theorem beispiel_zustimmung_stichtag_vorabend : zustimmungErforderlichAm ⟨2016, 5, 3⟩ 80000000 nein nein = none := by decide

/-- Grenztag: am 4. Mai 2016 gilt die Schwelle von 750 000 Euro (`some ja` über der Schwelle). -/
theorem beispiel_zustimmung_stichtag_grenztag : zustimmungErforderlichAm ⟨2016, 5, 4⟩ 80000000 nein nein = some ja := by decide

end AustrianLawLean.KrntWFG
