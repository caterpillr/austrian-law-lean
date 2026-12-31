import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärnten: Kärntner Wirtschaftsförderungsgesetz (K-WFG), Rückforderung mit Verzinsung (§ 9) und Zustimmung der Landesregierung (§ 35 Abs 3 lit a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000161, geltende Fassung am 30. Dezember 2026 (LGBl. Nr. 6/1993).
Dokumentnummern: § 9 `LKT12002530`; § 35 `LKT40020086` (ab 1. Jänner 2025),
davor `LKT40010737` (4. Mai 2016 bis 31. Dezember 2024). Die Schwelle von 750 000 Euro steht in beiden Fassungen gleich.
Die Fassung vor dem 4. Mai 2016 ist nicht gelesen: `zustimmungErforderlichAm` gibt dafür `none`.

Wortlaut, auf den sich die Sätze stützen:
* § 9 Abs 1: „mit 4 Prozent über dem Basiszinssatz, mindestens aber mit dem Referenzzinssatz, zu verzinsen sind, wenn,“ und die
  Buchstaben a) (über wesentliche Umstände nicht oder unvollständig unterrichtet), b) (durch Verschulden nicht innerhalb eines
  zumutbaren Zeitraumes oder nicht rechtzeitig durchgeführt) und c) (widmungswidrige Verwendung; Auflagen, Bedingungen oder
  Befristungen, die den Erfolg der Maßnahme sichern, nicht eingehalten; Berichte oder Nachweise nicht erbracht).
* § 35 Abs 3: „Der Fonds hat vor Zusicherung der Förderung … die Zustimmung der Landesregierung einzuholen“, a) „zu Einzelförderungen, die
  einen Förderungsbetrag von 750.000 Euro überschreiten“; b) zu Förderungen an ein Mitglied oder Ersatzmitglied eines Organs des Fonds;
  c) bei einem sonstigen Befangenheitsgrund nach § 20 Abs 2 hinsichtlich eines Kuratoriumsmitgliedes.

## Annahmen (Lesarten)

* „4 Prozent über dem Basiszinssatz“ sind vier Prozentpunkte über dem Basiszinssatz (Basis + 4), kein Zuschlag von vier Prozent des Basiszinssatzes.
* Zinssätze in Hundertstel Prozentpunkten (400 = 4 Prozent, 750 = 7,50 Prozent), mit Vorzeichen (`Int`), weil der Basiszinssatz negativ sein kann. Der Basiszinssatz ist eine Eingabe in dieser Einheit:
  sein Lauf nach § 9 Abs 2 und 3 (Diskontsatz 31. Dezember 1998, Verordnung der Landesregierung, Veränderungen unter 0,5 Prozentpunkten
  bleiben außer Betracht) ist nicht nachgerechnet.
* Die drei Buchstaben des § 9 Abs 1 sind Wertungen (`Wertung`), je ohne Voreinstellung. Ein Fehlen des Tatbestands ist `nein`, nur wenn
  alle drei feststehend `nein` sind.
* Beträge in Cent (75 000 000 Cent = 750 000 Euro). „Überschreiten“ heißt: mehr als die Schwelle; genau 750 000 Euro überschreiten die Schwelle nicht.
* Lit a gilt nur für Einzelförderungen: Ob eine Einzelförderung vorliegt, ist die Wertungseingabe `einzel`.
* Lit a des § 35 Abs 3 allein beantwortet die Zustimmungsfrage nicht; lit b und lit c sind Wertungseingaben.

## Rechtsprechung

RIS-Suche am 30. Dezember 2026: Titelsuche bei Vwgh, Lvwg und Vfgh sowie eine Volltextsuche beim Lvwg
(‚K-WFG Rückforderung Verzinsung‘) ohne Treffer; die Volltextsuche beim Vfgh zur Zustimmung der Landesregierung ergab nur UA 5/2015
(Untersuchungsausschuss, nicht zu § 35 gelesen). Keine Rechtssätze eingebunden.

## Befunde

* Der Zinssatz nach § 9 Abs 1 ist der höhere von Basiszinssatz plus vier Prozentpunkten und Referenzzinssatz. Verzinst wird ab
  Auszahlung der Fondsmittel; das Modell rechnet keinen Zeitraum.
* Die Zustimmung nach § 35 Abs 3 lit a hängt an der Betragsgrenze, die Schwelle selbst zählt nicht mit: bei 750 000 Euro nein, bei 750 000,01 Euro ja
  (`zustimmung_genau_schwelle_nein`, `zustimmung_ueber_schwelle_ja`). Eine Förderung an ein Organmitglied (lit b) bleibt davon unberührt.

## Nicht modelliert

* § 9 Abs 2 und 3: Lauf des Basiszinssatzes und die 0,5-Prozentpunkte-Schwelle (Eingabe, siehe oben).
* § 9 Abs 1 Satz 1 Vorbehalt bei der Gewährung und die Frage, ob der Fonds ihn tatsächlich ausgesprochen hat.
* § 9 Abs 1: Rückerstattung und vorzeitige Fälligkeit nach Kündigung (Rechtsfolge neben der Verzinsung) sowie die Zeit der Verzinsung.
* § 35 Abs 3 Zeitpunkt „vor Zusicherung der Förderung“ und die Vorlage einer Stellungnahme zum Förderungsfall (Verfahrensschritte, keine Frist).
* § 35 Abs 3 lit b und c: Mitglieder der Fondsorgane und Befangenheit (§ 20 Abs 2) als Eingaben, nicht als eigene Rechtsfrage. Die Zustimmungsregel wird nicht daraus abgeleitet, ob die Förderung tatsächlich zugesagt wurde.
* § 35 Abs 1, 2, 2a und 4 (Ziele, Leitlinien, Richtlinien, Weisungen), § 36 (Landesaufsicht, Fristen des Einspruchs),
  § 33 (Voranschlag bis 30. November, Jahresabschluss bis 31. März): Organisation des Fonds, nicht in diesem Modul.
* § 39 Abs 2 (vor dem Inkrafttreten des Gesetzes beantragte Förderungen: bisheriges Recht).
* Die Fassung vor dem 4. Mai 2016 ist nicht gelesen. Die Schilling-Regel zu § 35 Abs 3 lit a (Art II Abs 2 LGBl. Nr. 48/2000:
  zehn Millionen Schilling bis 31. Dezember 2001) ist abgelaufen.

## Geltungsbeginn

Der heutige § 9 Abs 2 knüpft an den Diskontsatz vom 31. Dezember 1998 an; frühere Fassungen des § 9 sind nicht gelesen.
`verzinsung` und `verzinsungAusgeloest` gelten deshalb nur für die heutige Fassung. § 35 Abs 3 lit a gilt in der heutigen Fassung
seit 1. Jänner 2025 mit derselben Schwelle wie seit 4. Mai 2016. Für Tage davor gibt `zustimmungErforderlichAm` `none`.

Suche am 31. Dezember 2026 im RIS (Landesrecht konsolidiert, Stand 15. Jänner 2027) nach Verordnungen und späteren Gesetzen, die an diesen Regeln etwas ändern: nichts gefunden.

## Stellen

@nicht-modelliert 10000161/p9/t1: Überschrift.
@key 10000161/p9/abs1
@nicht-modelliert 10000161/p9/abs2: Lauf des Basiszinssatzes; der Basiszinssatz ist Eingabe.
@nicht-modelliert 10000161/p9/abs3: Verordnung der Landesregierung zur Feststellung der Veränderungen; Eingabe.
@nicht-modelliert 10000161/p35/abs1: Strategische Ziele; keine Rechtsfolge für die Förderung im Einzelfall.
@nicht-modelliert 10000161/p35/abs2: Leitlinien des Fonds; Organisation.
@nicht-modelliert 10000161/p35/abs2a: Richtlinien auf Auftrag der Landesregierung; Organisation.
@key 10000161/p35/abs3
@nicht-modelliert 10000161/p35/abs4: Weisungen bei Aufgaben für das Land.

-/

namespace AustrianLawLean.KrntWFG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 9 Abs 1: Verzinsung der rückzuerstattenden Förderung -/

/-- Verzinsung nach § 9 Abs 1 Satz 1 in Hundertstel Prozentpunkten: Basiszinssatz plus 4 Prozentpunkte, mindestens der Referenzzinssatz. -/
def verzinsung (basis referenz : Int) : Int := max (basis + 400) referenz

/-- Ausgewiesen (entfaltet die Definition): nie niedriger als der Referenzzinssatz. -/
theorem verzinsung_mindestens_referenz (basis referenz : Int) : referenz ≤ verzinsung basis referenz :=
  Int.le_max_right _ _

/-- Ausgewiesen (entfaltet die Definition): nie niedriger als der Basiszinssatz plus vier Prozentpunkte. -/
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

/-- Buchstabe a: eine Einzelförderung (`einzel`), deren Förderungsbetrag die Schwelle überschreitet (strikt). -/
def zustimmungLitA (einzel : Wertung) (betragCent : Nat) : Wertung :=
  Wertung.und einzel (if zustimmungsschwelleCent < betragCent then ja else nein)

/-- § 35 Abs 3: Zustimmung nötig nach Buchstabe a, b oder c. -/
def zustimmungErforderlich (einzel : Wertung) (betragCent : Nat) (organ befangen : Wertung) : Wertung :=
  Wertung.oder (zustimmungLitA einzel betragCent) (Wertung.oder organ befangen)

/-- Fassung ab 4. Mai 2016 (`LKT40010737`, `LKT40020086`); davor nicht gelesen. -/
def zustimmungErforderlichAm (stichtag : Datum) (einzel : Wertung) (betragCent : Nat) (organ befangen : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2016, 5, 4⟩ then none else some (zustimmungErforderlich einzel betragCent organ befangen)

/-- Genau 750 000 Euro überschreiten die Schwelle nicht. -/
theorem zustimmung_genau_schwelle_nein : zustimmungLitA ja 75000000 = nein := by decide

/-- 750 000,01 Euro überschreiten die Schwelle. -/
theorem zustimmung_ueber_schwelle_ja : zustimmungLitA ja 75000001 = ja := by decide

/-- Beispiel: Förderung über der Schwelle, kein Organmitglied, kein Befangenheitsgrund: Zustimmung nötig. -/
theorem beispiel_zustimmung_ja : zustimmungErforderlich ja 80000000 nein nein = ja := by decide

/-- Beispiel: nur lit c feststehend ja (Befangenheit): Zustimmung nötig, auch unter der Schwelle. -/
theorem beispiel_zustimmung_befangen : zustimmungErforderlich ja 0 nein ja = ja := by decide

/-- Beispiel: nur lit b feststehend ja: Zustimmung nötig, auch unter der Schwelle. -/
theorem beispiel_zustimmung_organ : zustimmungErforderlich ja 0 ja nein = ja := by decide

/-- Beispiel: lit a nein, lit b offen: offen, nicht nein. -/
theorem beispiel_zustimmung_offen : zustimmungErforderlich ja 75000000 offen nein = offen := by decide

/-- Beispiel: alle drei feststehend nein: keine Zustimmung nach § 35 Abs 3. -/
theorem beispiel_zustimmung_nein : zustimmungErforderlich ja 0 nein nein = nein := by decide

/-- Beispiel: keine Einzelförderung, dann begründet lit a keine Zustimmung, auch über der Schwelle. -/
theorem keine_einzelfoerderung_nein (betragCent : Nat) : zustimmungLitA nein betragCent = nein := rfl

/-- Der Betrag wächst nur nach oben: wer über der Schwelle liegt, bleibt über ihr. -/
theorem zustimmung_litA_monoton {x y : Nat} (h : x ≤ y) (hx : zustimmungsschwelleCent < x) :
    zustimmungLitA ja y = ja := by
  have h2 : zustimmungsschwelleCent < y := Nat.lt_of_lt_of_le hx h
  unfold zustimmungLitA
  rw [ite_eq_left h2]
  rfl

/-- Beispiel für die Monotonie: 800 000 Euro sind über der Schwelle, also auch 900 000 Euro. -/
theorem beispiel_zustimmung_litA_monoton : zustimmungLitA ja 90000000 = ja :=
  zustimmung_litA_monoton (x := 80000000) (y := 90000000) (by decide) (by decide)

/-- Beispiel Stichtag: vor 4. Mai 2016 nicht gelesen, danach gilt der Wortlaut. -/
theorem beispiel_zustimmung_stichtag_vorher : zustimmungErforderlichAm ⟨2015, 1, 1⟩ ja 80000000 nein nein = none := by decide

/-- Grenztag: am 3. Mai 2016 gilt noch die vorige Fassung (`none`). -/
theorem beispiel_zustimmung_stichtag_vorabend : zustimmungErforderlichAm ⟨2016, 5, 3⟩ ja 80000000 nein nein = none := by decide

/-- Grenztag: am 4. Mai 2016 gilt die Schwelle von 750 000 Euro (`some ja` über der Schwelle). -/
theorem beispiel_zustimmung_stichtag_grenztag : zustimmungErforderlichAm ⟨2016, 5, 4⟩ ja 80000000 nein nein = some ja := by decide

end AustrianLawLean.KrntWFG
