import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# ASVG: Entrichtung, Dauer, Fälligkeit und Einzahlung der Beiträge (§§ 54a bis 59 ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 54a (`NOR40023512`), § 55
(`NOR40034212`), § 56a (`NOR40188768`), § 57 (`NOR12093508`), § 58 (`NOR40211781`), § 59 (`NOR40172551`).

Zitate:
* **§ 57 Abs 1 ASVG:** „allgemeine Beiträge nur zu entrichten, wenn und solange der (die) Versicherte während einer solchen Zeit
  Entgelt im Sinne des § 49 fortbezieht.“
* **§ 58 Abs 1 Satz 1:** „Die allgemeinen Beiträge sind am letzten Tag des Kalendermonates fällig, in den das Ende des
  Beitragszeitraumes fällt“.
* **§ 58 Abs 2 Satz 2:** „Er hat diese Beiträge auf seine Gefahr und Kosten zur Gänze einzuzahlen.“
* **§ 58 Abs 4 Satz 3:** „Dienstgebern, in deren Betrieb weniger als 15 Dienstnehmer beschäftigt sind, sind auf Verlangen die
  Beiträge jedenfalls vorzuschreiben.“
* **§ 59 Abs 1 Satz 1 und 2:** „Werden Beiträge nicht innerhalb von 15 Tagen“ (eingezahlt, so sind Verzugszinsen zu entrichten).
  „Erfolgt die Einzahlung zwar verspätet, aber noch innerhalb von drei Tagen nach Ablauf der 15-Tage-Frist, so bleibt diese
  Verspätung ohne Rechtsfolgen.“

## Rechtsprechung

* VwGH 28. 1. 2026, Ra 2022/08/0146 (`ECLI:AT:VWGH:2026:RA2022080146.L01`, Stammrechtssatz): Die Vertreterinnen und Vertreter nach
  § 58 Abs 5 haben die Pflichten zu erfüllen; die Verletzung ist Anknüpfungspunkt der Haftung nach § 67 Abs 10.
  (`ECLI:AT:VWGH:2026:RA2022080146.L02`): persönlich haftende Gesellschafter einer Personengesellschaft sind keine ‚Vertreter
  juristischer Personen‘.

Abgefragt am 28. 12. 2026: `ASVG §58`, VwGH, 134 Treffer, zehn angezeigt, zwei ausgewertet.

## Spannungen

**Wortlaut:**
* § 59 Abs 1 knüpft die drei Tage an den ‚Ablauf der 15-Tage-Frist‘; endet diese an einem freien Tag, ist unklar, ob vom
  verschobenen Ende gezählt wird. Das Modell antwortet in diesem Zweifelsfall ‚offen‘.

## Nicht modelliert

Die Sonderbeiträge nach der Satzung, der Beginn bei freien Dienstnehmern (§ 59 Abs 1 Z 2), die
Höhe der Verzugszinsen und die Aufteilung zwischen den Trägern.

## Stellen

@nicht-modelliert p55/abs1/satz1: Grundsatz der Beitragspflicht für die Dauer der Versicherung, keine eigene Rechnung
@nicht-modelliert p55/abs1/satz2: Anmerkung zum aufgehobenen Abs 2
@nicht-modelliert p56a/abs2/satz1: Einleitung der Z 1 und 2
@nicht-modelliert p56a/abs2/s1/satz2: Aufwertung, Jahreswerte in `praesenzPauschaleMonat`
@nicht-modelliert p56a/abs3/satz2: Verweis auf § 52 Abs 3
@nicht-modelliert p56a/abs3/satz3: Anmerkung mit Jahresbeträgen
@nicht-modelliert p54a/abs1/satz1: Einleitung der Z 1 bis 3
@nicht-modelliert p58/abs1/satz3: Satzung regelt die Sonderbeiträge
@nicht-modelliert p58/abs2/satz4: Bezieher ausländischer Renten, Verweis auf § 73a
@nicht-modelliert p58/abs3/s1/satz2: Gefahr und Kosten der Einzahlung
@nicht-modelliert p58/abs4/satz2: Ermächtigung der Satzung
@nicht-modelliert p58/abs4/satz4: Empfänger der Beiträge Teilversicherter
@nicht-modelliert p58/abs6/satz1: Prozessführung des Trägers
@nicht-modelliert p58/abs6/satz2: Vertretung anderer Rechtsträger
@nicht-modelliert p58/abs6/satz3: Einhebung von Nebengebühren
@nicht-modelliert p58/abs6/satz4: Begriff der Beitragsforderungen
@nicht-modelliert p58/abs7: Satzung für Teilversicherte in der Unfallversicherung
@nicht-modelliert p59/abs1/s1/satz1: Verzugszinsen und Zuschläge dem Grunde nach, die Höhe nicht gerechnet
@nicht-modelliert p59/abs1/s1/satz3: Zinssatz, nicht gerechnet
@nicht-modelliert p59/abs1/s1/satz4: Berechnung bei Änderung des Zinssatzes
@nicht-modelliert p59/abs1/s1/satz5: Verweis auf § 108 Abs 3 BAO
@nicht-modelliert p59/abs1/s1/satz6: Abrundung der Grundlage der Zinsen
@nicht-modelliert p59/abs1/z1: Beginn mit der Fälligkeit, Eingabe von `einzahlungsEnde`
@nicht-modelliert p59/abs1/z2: Beginn bei freien Dienstnehmern ab Ende des Zahlungsmonats, nicht gerechnet
@nicht-modelliert p59/abs2/satz1: Ermessen der Herabsetzung
@nicht-modelliert p59/abs2/satz2: Ermessen der Nachsicht
@nicht-modelliert p59/abs4: Aufteilung zwischen den Trägern

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54a bis 59 ASVG, VwGH Ra 2022/08/0146 | `asvg_einzahlungsfrist58`, `asvg_beitragsschuldner58`

namespace AustrianLawLean.ASVG.Faelligkeit58

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender anerkannterFeiertag verschiebeP)
open AustrianLawLean.AVG.Fristen (wtNr)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-- § 54a: Ein Dritter (Gebietskörperschaft, Interessenvertretung, Verein) schuldet den Anteil der Versicherten, wenn er das mit
    dem Träger vereinbart hat und der Dienstgeber verständigt ist; dann zahlt der Dienstgeber nur seinen Teil.
    @key p54a/abs1/z1, p54a/abs1/z2, p54a/abs1/z3, p54a/abs1/s1/satz1, p54a/abs1/s1/satz2, p54a/abs2 -/
def drittZahlt (vereinbarung verstaendigung : Bool) : Bool := vereinbarung && verstaendigung

/-- § 56a Abs 1 und Abs 3 Satz 1: Während Präsenz- oder Ausbildungsdienst ruht die Beitragspflicht in der Krankenversicherung,
    außer bei Teilversicherten nach § 8 Abs 1 Z 1 lit e.
    @key p56a/abs1, p56a/abs3/satz1 -/
def kvRuhtImDienst (teilversichertLitE : Bool) : Bool := !teilversichertLitE

/-- § 56a Abs 2: monatlicher Pauschalbetrag des Bundes je Angehörigem, samt Zusatzbeitrag (Cent; Anm 1 und 2).
    @key p56a/abs2/z1, p56a/abs2/z2, p56a/abs2/s1/satz1 -/
def praesenzPauschaleMonat : Nat → Option (Nat × Nat)
  | 2017 => some (6913, 553) | 2018 => some (7113, 569) | 2019 => some (7255, 580) | 2020 => some (7480, 598)
  | 2021 => some (7727, 618) | 2022 => some (7889, 631) | 2023 => some (8134, 651) | 2024 => some (8419, 674)
  | 2025 => some (8949, 716) | 2026 => some (9602, 768) | _ => none

/-- § 56a Abs 2 letzter Satz: ein Dreißigstel je Tag, das Siebenfache davon je Woche (Cent mal 30).
    @key p56a/abs2/s1/satz3 -/
def praesenzWocheMal30 (monat : Nat) : Nat := 7 * monat

/-- § 57: Beiträge während gemeldeter Arbeitsunfähigkeit oder Wochengeldanspruch: nur solange Entgelt fortgezahlt wird;
    ohne Krankengeldanspruch nach § 138 Abs 2 auch ohne Entgelt weiter.
    @key p57/abs1, p57/abs2 -/
def beitraegeWaehrendKrankheit (entgeltFortbezug ausgeschlossenNach138 : Bool) : Wertung :=
  if ausgeschlossenNach138 || entgeltFortbezug then .ja else .nein

/-- § 58 Abs 1 Satz 1 und Abs 1a: Fälligkeit: letzter Tag des Beitragsmonats; bei Eintritt nach dem 15. (§ 34 Abs 2) letzter
    Tag des Folgemonats.
    @key p58/abs1/satz1, p58/abs1a -/
def faellig (j m : Nat) (eintrittNach15 : Bool) : Datum :=
  let n := if eintrittNach15 then m + 1 else m
  let jj := j + (n - 1) / 12
  let mm := (n - 1) % 12 + 1
  ⟨jj, mm, Datum.tageImMonat jj mm⟩

/-- Ist der Tag ein Werktag? Ob der Samstag zählt, sagen die Sätze nicht; er ist Eingabe. -/
def istWerktag (samstagZaehlt : Bool) (t : Nat) : Bool :=
  !(wtNr t == 6 || anerkannterFeiertag (argKalender .offen) t || (!samstagZaehlt && wtNr t == 5))

/-- Der erste Werktag nach dem Tag t. -/
def naechsterWerktag (samstagZaehlt : Bool) (t : Nat) : Nat :=
  verschiebeP (fun d => !istWerktag samstagZaehlt d) 14 (t + 1)

/-- Wie die Beitragsvorschreibung zugeht. -/
inductive Zugang where
  /-- Aufgabe zur Post. -/
  | post (aufgabe : Datum)
  /-- Zustellung durch Organe des Trägers. -/
  | organ (zustellung : Datum)
  deriving Repr

/-- § 58 Abs 1 Satz 2 und § 59 Abs 3: Fälligkeit und Beginn der 15 Tage bei Vorschreibung: mit Ablauf des zweiten Werktages
    nach Aufgabe zur Post, bei Zustellung durch Organe mit dem Zeitpunkt der Zustellung.
    @key p58/abs1/satz2, p59/abs3 -/
def faelligVorgeschrieben (samstagZaehlt : Bool) : Zugang → Datum
  | .post a => Datum.ofTag (naechsterWerktag samstagZaehlt (naechsterWerktag samstagZaehlt a.toTag))
  | .organ z => z

/-- § 58 Abs 2: Wer die Beiträge schuldet. -/
inductive Schuldner where
  | dienstgeber
  | dienstnehmer
  | gleichgestellteSelbst
  deriving DecidableEq, Repr

/-- Der Anteil der Versicherten in einem geringfügigen Verhältnis (Satz 5) und der heimarbeitergleichgestellten Person (Satz 3)
    schuldet sie selbst, alles andere der Dienstgeber (Satz 1).
    @key p58/abs2/satz1, p58/abs2/satz2, p58/abs2/satz3, p58/abs2/satz5 -/
def schuldner (gleichgestellt geringfuegig anteilVersicherte : Bool) : Schuldner :=
  if gleichgestellt then .gleichgestellteSelbst
  else if geringfuegig && anteilVersicherte then .dienstnehmer else .dienstgeber

/-- § 58 Abs 3: Freie Dienstnehmer: Beitragsnachzahlungen wegen unwahrer oder mangelnder Auskunft schuldet jede Seite für ihren
    Teil.
    @key p58/abs3/satz1, p58/abs3/z1, p58/abs3/z2, p58/abs3/s1/satz1 -/
def nachzahlungGetrennt (freierDienstnehmer auskunftFehlerhaft : Bool) : Bool := freierDienstnehmer && auskunftFehlerhaft

/-- § 58 Abs 4 Satz 1 und 3: Selbstberechnung; bei weniger als 15 Dienstnehmern auf Verlangen Vorschreibung. Sonst sagt Satz 3
    nichts.
    @key p58/abs4/satz1, p58/abs4/satz3 -/
def vorschreibungGeschuldet (dienstnehmer : Nat) (verlangt : Bool) : Wertung :=
  if verlangt && decide (dienstnehmer < 15) then .ja else .offen

/-- § 58 Abs 5: Vertreterinnen und Vertreter haben die Pflichten zu erfüllen; persönlich haftende Gesellschafter sind keine
    Vertreter juristischer Personen (Ra 2022/08/0146).
    @key p58/abs5/satz1, p58/abs5/satz2 -/
def vertreterPflicht (vertreterJuristischerPerson gesetzlicherVertreterNatuerlicherPerson vermoegensverwalter : Bool) : Bool :=
  vertreterJuristischerPerson || gesetzlicherVertreterNatuerlicherPerson || vermoegensverwalter

/-- § 58 Abs 8: Bei geringfügiger Beschäftigung kann vereinbart werden, bis zum 15. Jänner des Folgejahres zu zahlen.
    @key p58/abs8 -/
def geringfuegigZahlungsziel (jahr : Nat) (vereinbart : Bool) : Option Datum :=
  if vereinbart then some ⟨jahr + 1, 1, 15⟩ else none

/-- § 59 Abs 1 Satz 1: Ende der 15 Tage nach der Fälligkeit.
    @key p59/abs1/satz1 -/
def einzahlungsEnde (faellig : Datum) : Datum := faellig.plusTage 15

/-- § 59 Abs 1: Bleibt die Einzahlung ohne Verzugsfolgen? Innerhalb der 15 Tage und der drei weiteren Tage ja. Danach `nein`,
    außer ein Verschieben des 15-Tage-Endes oder des dritten Tages an einem freien Tag kann den Tag noch erfassen (‚offen‘).
    @key p59/abs1/s1/satz2 -/
def einzahlungFolgenlos (faellig tag : Datum) : Wertung :=
  let e := einzahlungsEnde faellig
  if Datum.le tag (e.plusTage 3) then .ja
  else if inFrist (argKalender .offen) (e.plusTage 3) tag = .nein &&
      inFrist (argKalender .offen) e tag.vortag.vortag.vortag = .nein then .nein else .offen

/-- § 59 Abs 1 und 3: wie `einzahlungFolgenlos`, für vorgeschriebene Beiträge. Hängt das Ergebnis davon ab, ob der Samstag ein
    Werktag ist, bleibt es offen. -/
def einzahlungVorgeschriebenFolgenlos (zugang : Zugang) (tag : Datum) : Wertung :=
  let mit_ := einzahlungFolgenlos (faelligVorgeschrieben true zugang) tag
  if mit_ = einzahlungFolgenlos (faelligVorgeschrieben false zugang) tag then mit_ else .offen

/-- Vorschreibung: zur Post am Donnerstag, 4. März 2027: der zweite Werktag ist der Samstag (6. März) oder der Montag
    (8. März). Durch Organe zählt der Tag der Zustellung. -/
theorem asvg_vorschreibung58 :
    faelligVorgeschrieben true (.post ⟨2027, 3, 4⟩) = ⟨2027, 3, 6⟩ ∧
    faelligVorgeschrieben false (.post ⟨2027, 3, 4⟩) = ⟨2027, 3, 8⟩ ∧
    faelligVorgeschrieben true (.post ⟨2027, 3, 26⟩) = ⟨2027, 3, 30⟩ ∧
    faelligVorgeschrieben false (.post ⟨2027, 3, 26⟩) = ⟨2027, 3, 31⟩ ∧
    faelligVorgeschrieben true (.organ ⟨2027, 3, 4⟩) = ⟨2027, 3, 4⟩ ∧
    einzahlungVorgeschriebenFolgenlos (.organ ⟨2027, 3, 4⟩) ⟨2027, 3, 22⟩ = .ja ∧
    einzahlungVorgeschriebenFolgenlos (.post ⟨2027, 3, 4⟩) ⟨2027, 3, 24⟩ = .ja ∧
    einzahlungVorgeschriebenFolgenlos (.post ⟨2027, 3, 4⟩) ⟨2027, 3, 25⟩ = .offen ∧
    einzahlungFolgenlos ⟨2027, 3, 6⟩ ⟨2027, 3, 26⟩ = .nein ∧ einzahlungFolgenlos ⟨2027, 3, 8⟩ ⟨2027, 3, 26⟩ = .ja ∧
    einzahlungVorgeschriebenFolgenlos (.post ⟨2027, 3, 4⟩) ⟨2027, 3, 26⟩ = .offen ∧
    einzahlungVorgeschriebenFolgenlos (.post ⟨2027, 3, 4⟩) ⟨2027, 4, 30⟩ = .nein := by decide +kernel

/-- Fälligkeit und Einzahlung: Beitrag für Oktober 2026 fällig am 31. 10.; die 15 Tage enden am 15. 11. (Sonntag). -/
theorem asvg_einzahlungsfrist58 :
    faellig 2026 10 false = ⟨2026, 10, 31⟩ ∧ faellig 2026 12 true = ⟨2027, 1, 31⟩ ∧
    faellig 2026 2 false = ⟨2026, 2, 28⟩ ∧ einzahlungsEnde ⟨2026, 10, 31⟩ = ⟨2026, 11, 15⟩ ∧
    einzahlungFolgenlos ⟨2026, 10, 31⟩ ⟨2026, 11, 18⟩ = .ja ∧ einzahlungFolgenlos ⟨2026, 10, 31⟩ ⟨2026, 11, 19⟩ = .offen ∧
    einzahlungFolgenlos ⟨2026, 10, 31⟩ ⟨2026, 11, 30⟩ = .nein ∧
    geringfuegigZahlungsziel 2026 true = some ⟨2027, 1, 15⟩ ∧ geringfuegigZahlungsziel 2026 false = none := by
  decide +kernel

/-- Schuldner, Vorschreibung, Vertreter, Krankheit, Präsenzdienst. -/
theorem asvg_beitragsschuldner58 :
    schuldner false true true = .dienstnehmer ∧ schuldner false true false = .dienstgeber ∧
    schuldner false false true = .dienstgeber ∧ schuldner true false false = .gleichgestellteSelbst ∧
    nachzahlungGetrennt true true = true ∧ nachzahlungGetrennt false true = false ∧
    vorschreibungGeschuldet 14 true = .ja ∧ vorschreibungGeschuldet 15 true = .offen ∧
    vorschreibungGeschuldet 14 false = .offen ∧ vertreterPflicht false false false = false ∧
    vertreterPflicht true false false = true ∧ vertreterPflicht false true false = true ∧
    vertreterPflicht false false true = true ∧ drittZahlt true true = true ∧ drittZahlt true false = false ∧
    drittZahlt false true = false ∧ kvRuhtImDienst false = true ∧ kvRuhtImDienst true = false ∧
    beitraegeWaehrendKrankheit true false = .ja ∧ beitraegeWaehrendKrankheit false false = .nein ∧
    beitraegeWaehrendKrankheit false true = .ja ∧ praesenzPauschaleMonat 2026 = some (9602, 768) ∧
    praesenzPauschaleMonat 2027 = none ∧ praesenzWocheMal30 9602 = 67214 := by decide

/-- Die verlautbarten Monatsbeträge der Jahre 2017 bis 2026 (Krankenversicherung, Unfallversicherung; Cent). -/
theorem asvg_praesenzbetraege56a :
    [2016, 2017, 2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026].map praesenzPauschaleMonat =
      [none, some (6913, 553), some (7113, 569), some (7255, 580), some (7480, 598), some (7727, 618), some (7889, 631),
       some (8134, 651), some (8419, 674), some (8949, 716), some (9602, 768)] := by decide

/-- Jahreswechsel der Fälligkeit und die drei Tage an einem Werktagsende. -/
theorem asvg_faelligkeit58_jahreswechsel :
    faellig 2026 11 true = ⟨2026, 12, 31⟩ ∧ faellig 2026 11 false = ⟨2026, 11, 30⟩ ∧
    einzahlungFolgenlos ⟨2027, 1, 31⟩ ⟨2027, 2, 18⟩ = .ja ∧
    einzahlungFolgenlos ⟨2027, 1, 31⟩ ⟨2027, 2, 19⟩ = .nein := by decide +kernel

end AustrianLawLean.ASVG.Faelligkeit58
