import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärnten: Spiel- und Glücksspielautomatengesetz, Automatensalon und Bewilligung (§§ 8, 10, 12)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000248 (Abkürzung im RIS: K-SGAG), geltende Fassung am 29. Dezember 2026.
Dokumentnummern: § 8 LKT40009891 (ab 25. Juni 2014), § 10 LKT40012722 (ab 1. Dezember 2018), § 12 LKT40019967 (ab 10. Dezember 2024).
Die Fassungen davor sind nicht Wortlaut-geprüft. § 10 ist im Zwischenspeicher als Fassung 2018 geführt; sein Wortlaut ist hier
aus dem Gesamttext der geltenden Fassung übernommen (Stand 29. Dezember 2026), nicht aus einer Einzelfassung.

Zitate (wörtlich, gekürzt mit …):
* **§ 8 Abs 2 Satz 1** (LKT40009891; Satz 2 nicht geprüft): „… hat der Bewilligungsinhaber bzw. haben die Bewilligungsinhaber die Landesausspielungen mit Glücksspielautomaten bis zum Ablauf einer von der Behörde mit längstens einem Jahr festzusetzenden Frist weiter durchzuführen.“
* **§ 10 Abs 2** (Gesamttext): „In einem Automatensalon müssen mindestens zehn, dürfen jedoch höchstens 50 Glücksspielautomaten gleichzeitig aufgestellt und betrieben werden.“
* **§ 10 Abs 5** (Gesamttext), Satz 2: „Der Mindestabstand zwischen dem Standort eines Automatensalons und den im ersten Satz genannten Einrichtungen muss 100 Meter Luftlinie betragen.“
* **§ 12 Abs 3 lit c** (LKT40019967): „die angestrebte Dauer der Bewilligung, wobei diese die Dauer der erteilten Ausspielbewilligung nicht übersteigen darf,“
* **§ 12 Abs 4 lit b und c** (LKT40019967): „… b) die für den Bewilligungswerber im Bescheid zur Erteilung der Ausspielbewilligung festgelegte höchstzulässige Anzahl an Glücksspielautomaten nicht überschritten wird (§ 9 Abs. 5 lit. c), und c) die für den Automatensalon in der Standortbewilligung festgelegte höchste zulässige Anzahl an Glücksspielautomaten nicht überschritten wird.“
* **§ 12 Abs 9** (LKT40019967): „Die Behörde darf die Bewilligung zum Aufstellen und zum Betrieb eines Glücksspielautomaten höchstens für die Dauer der Standortbewilligung erteilen.“

## Lesarten

* **Glücksspielautomaten, nicht Spielautomaten.** Das Gesetz hat zwei Gerätearten (§ 2 Abs 5 und Abs 7). § 4 Abs 3 (Standort mit
  mehr als zehn Spielautomaten) betrifft die Unterhaltungsgeräte und ist hier nicht anwendbar; für Glücksspielautomaten in einem
  Automatensalon gilt § 10 Abs 5.
* **§ 10 Abs 5, Satz 1 und 2.** Der Mindestabstand von 100 Metern hat keine Ausnahme. Die Würdigung nach Satz 1 (aufgrund der
  Entfernung ist anzunehmen, dass die Interessen des Kinder-, Jugend- und Spielerschutzes nicht verletzt werden) ist eine Eingabe
  mit Wertung; ohne sie steht der Standort nie fest. Der Mindestabstand selbst ist eine Messung.
* **§ 12 Abs 9 ist eine Höchstdauer, kein Versagungsgrund.** Die Behörde darf höchstens für die Dauer der Standortbewilligung
  erteilen; ein Antrag auf eine längere Dauer kann mit der kürzeren erteilt werden (`erteiltHoechstMonate`). Dagegen ist die Grenze
  der Ausspielbewilligung nach § 12 Abs 3 lit c eine Anforderung an den Antrag.
* **§ 12 Abs 4 lit b, „die Anzahl“.** Der Satz nennt die höchstzulässige Anzahl „für den Bewilligungswerber“, ohne zu sagen,
  ob die bereits bewilligten Automaten mitzählen. Das Modell nimmt die Anzahl *nach* der Erteilung (`anzahlNach`) als Eingabe.
* **§ 12 Abs 4 als notwendige Bedingung.** „darf nur erteilt werden, wenn“ nennt Voraussetzungen, keine Zusage. Ein `ja`
  heißt nur: die geprüften Bedingungen stehen der Erteilung nicht entgegen. Ob die Behörde erteilt, bleibt offen.
* **§ 8 Abs 2, Monate und Satz 2.** Das Modell rechnet die Frist in ganzen Monaten; „längstens einem Jahr“ ist also höchstens
  12 Monate. Die Frist ist von der Behörde so zu bestimmen, dass ein neuer Inhaber anschließen kann (Satz 2): das ist nicht geprüft.

## Geltungsbeginn

Die Fassungen seit 25. Juni 2014 (§ 8), 1. Dezember 2018 (§ 10) und 10. Dezember 2024 (§ 12) gelten in den Dokumentnummern oben.
Für Bewilligungen, Standorte oder Taten vor diesen Tagen macht das Modell keine Aussage über die frühere Wortlautfassung.

## Befunde

* **80 Meter von einer Schule steht der Bewilligung eines Automatensalons entgegen.** Der Mindestabstand des § 10 Abs 5 gilt bei
  der Erteilung ohne Ausnahme; eine Würdigung kann ihn nicht ersetzen. Spätere, nicht vom Inhaber bewirkte Änderungen (§ 10
  Abs 6) sind nicht modelliert.
* **Die Standortbewilligung kürzt die Dauer, sie verhindert die Bewilligung nicht (§ 12 Abs 9).** Ein Antrag auf 13 Monate bei
  einer Standortbewilligung von 12 Monaten kann für 12 Monate erteilt werden (`krnt_standort_kuerzt_dauer`).
* **Die Bewilligung kann nicht länger laufen als die Ausspielbewilligung (§ 12 Abs 3 lit c).** Dasselbe gilt für die angestrebte Dauer.
* **Nach Verzicht, Zurücklegung oder Wegfall einer Ausspielbewilligung ist die Frist des Weiterbetriebs höchstens ein Jahr
  (§ 8 Abs 2 Satz 1).**

## Rechtsprechung

* Suche im Zwischenspeicher (Stand 29. Dezember 2026, `judikatur "Spiel- und GlücksspielautomatenG Krnt" --gericht Vwgh`, 5 Treffer):
  ECLI:AT:VWGH:2025:RA2022060032 (und die Teile .L02 bis .L05) und ECLI:AT:VWGH:2022:RO2018060020 betreffen § 25 Abs 4 und die
  Beschlagnahme. Die Lvwg-Treffer zu § 8 betreffen das Baurecht oder andere Gesetze. Keine Entscheidung zu § 8 Abs 2, § 10 Abs 5,
  § 12 Abs 3, Abs 4 und Abs 9 im Zwischenspeicher.
* Daraus folgt: keine Auslegung durch ein Höchstgericht. Die Lesarten oben sind Lesarten des Wortlauts.

## Nicht modelliert

* § 4 (Betriebs- und Standorterfordernisse der Spielautomaten, § 2 Abs 7): nicht Glücksspielautomaten; nicht modelliert.
* § 10 Abs 3 (Öffnungszeit zwischen zehn Uhr und vier Uhr), Abs 4 (Abstand zu Spielbanken und zu anderen Automatensalons nach Gemeindegröße,
  Einwohnerzahl nach dem Finanzausgleich), Abs 5 Satz 1 als Würdigung (Eingabe), Abs 6 (Änderungen der Abstände): nicht modelliert.
* § 8 Abs 1 und 3 (Betriebspflicht, kurzzeitige Ausfälle): nicht modelliert.
* § 8 Abs 2 Satz 2 (Bestimmung der Frist, Anschluss eines neuen Inhabers): nicht geprüft; die Frist ist eine Eingabe. Satz 3
  (Weiterbetrieb, solange über fristgerechte Anträge nicht entschieden ist) ist nicht modelliert.
* § 12 Abs 3 lit a, b, d, e und f (Angaben und Nachweise im Antrag): in der Eingabe `antragVollstaendig`.
* § 12 Abs 1, Abs 5 bis 8 und Abs 10 (Bewilligungspflicht, Pflichten nach der Erteilung, Bescheinigungen, Vignetten,
  Anschlüsse): nicht modelliert.
* § 12 Abs 2 (Bewilligung nur an den Inhaber einer Ausspielbewilligung): in der Eingabe `ausspielInhaber`.
* § 13 (Erlöschen): eine Aufzählung ohne eigene Berechnung, nicht modelliert.
* § 1 Abs 3 (Ausnahmen vom Gesetz): betrifft die Spielautomaten nach § 2 Abs 7; nicht geprüft, für Glücksspielautomaten nicht berührt geprüft.
* § 15 Abs 1 bis 3 (Spielerschutz) sind in `Spielerschutz.lean` modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 Abs 2, 10 Abs 2 und 5, 12 Abs 3, 4 und 9 K-SGAG | `krnt_standort_80_meter_nein`, `krnt_standort_kuerzt_dauer`

namespace AustrianLawLean.KrntSpAG

open AustrianLawLean.Grundlagen.Wertung

/-! ## § 10: Automatensalon -/

/-- Mindestanzahl der Glücksspielautomaten im Automatensalon (§ 10 Abs 2). -/
def salonMindestAnzahl : Nat := 10

/-- Höchstanzahl der Glücksspielautomaten im Automatensalon (§ 10 Abs 2). -/
def salonHoechstAnzahl : Nat := 50

/-- Mindestabstand des Automatensalons zu Schulen und anderen Einrichtungen in Metern (§ 10 Abs 5 Satz 2). -/
def salonMindestabstandMeter : Nat := 100

/-- Zahl der Automaten im Salon nach § 10 Abs 2 (zehn bis 50). -/
def salonAnzahlZulaessig (anzahl : Nat) : Wertung :=
  if salonMindestAnzahl ≤ anzahl ∧ anzahl ≤ salonHoechstAnzahl then .ja else .nein

/-- Steht der Standort eines Automatensalons nach § 10 Abs 5 der Standortbewilligung nicht entgegen? Der Mindestabstand von
100 Metern hat keine Ausnahme (`meter` ist eine Messung). Die Würdigung nach Satz 1 (`wuerdigung`) ist eine Eingabe. Beides
muss stimmen: ein sicher zu geringer Abstand gibt `nein`, auch wenn die Würdigung offen ist. -/
def standortAbstandNichtEntgegen (meter : Nat) (wuerdigung : Wertung) : Wertung :=
  Wertung.und (if salonMindestabstandMeter ≤ meter then .ja else .nein) wuerdigung

/-- Ein Standort 80 Meter von einer Schule steht der Erteilung entgegen, auch wenn die Würdigung offen ist. -/
theorem krnt_standort_80_meter_nein : standortAbstandNichtEntgegen 80 .offen = .nein := by
  decide

/-- Bei 100 Metern hängt die Antwort von der Würdigung ab: offen, wenn sie offen ist. -/
example : standortAbstandNichtEntgegen 100 .offen = .offen := by
  decide

/-! ## § 8 Abs 2: Weiterbetrieb längstens ein Jahr -/

/-- Höchstdauer des Weiterbetriebs nach § 8 Abs 2 in Monaten („längstens einem Jahr“). -/
def weiterbetriebHoechstMonate : Nat := 12

/-- Ist die von der Behörde festgesetzte Frist des Weiterbetriebs nach § 8 Abs 2 zulässig? Länger als zwölf Monate ist `nein`
(Satz 1). Sonst muss sie so bestimmt sein, dass mit ihrem Ablauf ein neuer Bewilligungsinhaber die Landesausspielungen durchführen
kann (Satz 2, `neuerInhaberKannUebernehmen`, Eingabe). -/
def weiterbetriebFristZulaessig (monate : Nat) (neuerInhaberKannUebernehmen : Wertung) : Wertung :=
  if monate ≤ weiterbetriebHoechstMonate then neuerInhaberKannUebernehmen else .nein

/-- Zwölf Monate genügen der Höchstdauer, dreizehn nicht (Grenzfall „längstens einem Jahr“). -/
theorem krnt_weiterbetrieb_zwoelf_ja_dreizehn_nein :
    weiterbetriebFristZulaessig 12 .ja = .ja ∧ weiterbetriebFristZulaessig 13 .ja = .nein ∧
    weiterbetriebFristZulaessig 12 .nein = .nein ∧ weiterbetriebFristZulaessig 6 .offen = .offen := by
  decide

/-! ## § 12 Abs 3, 4 und 9: Bewilligung eines Glücksspielautomaten -/

/-- Angaben eines Antrags auf Bewilligung eines Glücksspielautomaten nach § 12 Abs 1, Abs 3, Abs 4 und Abs 9. Alle Felder sind
Eingaben ohne Voreinstellung. Die Anzahl gilt nach der Erteilung (Lesart oben). -/
structure GlueckspielAntrag where
  /-- Angestrebte Dauer der Bewilligung in Monaten (§ 12 Abs 3 lit c). -/
  dauerMonate : Nat
  /-- Dauer der erteilten Ausspielbewilligung in Monaten (§ 12 Abs 3 lit c). -/
  ausspielDauerMonate : Nat
  /-- Dauer der erteilten Standortbewilligung in Monaten (§ 12 Abs 9). -/
  standortDauerMonate : Nat
  /-- Anzahl der Glücksspielautomaten nach der Erteilung (§ 12 Abs 4 lit b und c, Lesart oben). -/
  anzahlNach : Nat
  /-- Höchstzulässige Anzahl nach der Ausspielbewilligung (§ 12 Abs 4 lit b). -/
  obergrenzeAusspiel : Nat
  /-- Höchstzulässige Anzahl nach der Standortbewilligung des Automatensalons (§ 12 Abs 4 lit c). -/
  obergrenzeStandort : Nat
  /-- Der Antrag erfüllt die Anforderungen des § 12 Abs 3 lit a, b, d, e und f sowie Abs 4 lit a (Eingabe). -/
  antragVollstaendig : Wertung
  /-- Der Antragsteller ist Inhaber einer Ausspielbewilligung (§ 12 Abs 2, Eingabe). -/
  ausspielInhaber : Wertung

/-- Die Dauer der Bewilligung übersteigt die der Ausspielbewilligung nicht (§ 12 Abs 3 lit c). -/
def GlueckspielAntrag.dauerOk (a : GlueckspielAntrag) : Wertung :=
  if a.dauerMonate ≤ a.ausspielDauerMonate then .ja else .nein

/-- Höchstdauer, für die nach dem Antrag erteilt werden darf: die angestrebte Dauer, höchstens die der Standortbewilligung
(§ 12 Abs 9). -/
def GlueckspielAntrag.erteiltHoechstMonate (a : GlueckspielAntrag) : Nat :=
  min a.dauerMonate a.standortDauerMonate

/-- Die Anzahl überschreitet keine der beiden Höchstzahlen (§ 12 Abs 4 lit b und c). -/
def GlueckspielAntrag.anzahlOk (a : GlueckspielAntrag) : Wertung :=
  if a.anzahlNach ≤ min a.obergrenzeAusspiel a.obergrenzeStandort then .ja else .nein

/-- Steht der Antrag der Erteilung nach § 12 Abs 2 bis 4 nicht entgegen? Die Bedingungen sind notwendig: `ja` heißt nur,
dass die geprüften Bedingungen erfüllt sind, nicht, dass die Behörde erteilt. Ein sicher nicht erfülltes Erfordernis gibt
`nein`, auch wenn andere Eingaben offen sind (‚feststehend schlägt offen‘). -/
def GlueckspielAntrag.hindertNichtErteilung (a : GlueckspielAntrag) : Wertung :=
  Wertung.und a.dauerOk (Wertung.und a.anzahlOk (Wertung.und a.ausspielInhaber a.antragVollstaendig))

/-- Ein Antrag auf 13 Monate bei einer Standortbewilligung von 12 Monaten wird nicht wegen § 12 Abs 9 abgelehnt: Er steht der
Erteilung nicht entgegen, erteilt werden darf aber höchstens für 12 Monate. -/
theorem krnt_standort_kuerzt_dauer :
    (GlueckspielAntrag.mk 13 24 12 50 60 50 .ja .ja).hindertNichtErteilung = .ja ∧
    (GlueckspielAntrag.mk 13 24 12 50 60 50 .ja .ja).erteiltHoechstMonate = 12 := by
  decide

/-- Beispiel: alle Erfordernisse erfüllt, Antragsangaben vollständig: ja (steht nicht entgegen). -/
example : (GlueckspielAntrag.mk 12 12 12 50 60 50 .ja .ja).hindertNichtErteilung = .ja := by
  decide

/-- Beispiel: 25 Monate bei 24 Monaten Ausspielbewilligung (§ 12 Abs 3 lit c): nein. -/
example : (GlueckspielAntrag.mk 25 24 30 50 60 50 .ja .ja).hindertNichtErteilung = .nein := by
  decide

/-- Beispiel: 51 Automaten bei einer Standortgrenze von 50, sonst alles erfüllt: nein. -/
example : (GlueckspielAntrag.mk 12 12 12 51 60 50 .ja .ja).hindertNichtErteilung = .nein := by
  decide

/-- Beispiel: Antragsangaben nicht geprüft, sonst alles erfüllt: offen. -/
example : (GlueckspielAntrag.mk 12 12 12 50 60 50 .ja .offen).hindertNichtErteilung = .offen := by
  decide

/-! ## Grenzen (Mutationsprüfung)

Vertauschte Argumente in `Wertung.und` sind gleichwertig. -/

theorem krnt_salon_grenzen :
    salonAnzahlZulaessig 9 = .nein ∧ salonAnzahlZulaessig 10 = .ja ∧ salonAnzahlZulaessig 50 = .ja ∧
    salonAnzahlZulaessig 51 = .nein ∧ standortAbstandNichtEntgegen 99 .ja = .nein := by decide

end AustrianLawLean.KrntSpAG
