import AustrianLawLean.PartG.Valorisierung

/-!
# Meldungen an den Rechnungshof: Spenden, Wahlwerbungsbericht, Rechenschaftsbericht (§§ 4, 4a, 5, 6, 7, 10 PartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Parteiengesetz 2012 (PartG), BGBl. I Nr. 56/2012, § 4 (`NOR40270451`), § 4a
(`NOR40245739`), § 5 (`NOR40245733`), § 6 (`NOR40269640`), § 7 (`NOR40245735`), § 10 (`NOR40245738`). Eine Abfrage mit `--datum 2030-01-01` liefert für
alle sechs Bestimmungen dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die Euro-Schwellen, die § 14 Abs 2 PartG valorisiert, nimmt das
Modul aus `PartG.Valorisierung`; Schwellen, die § 14 Abs 2 nicht nennt (§ 5 Abs 4a, § 6 Abs 3), stehen mit dem Wortlaut.

Zitate:
* **§ 6 Abs 2 Satz 1 PartG:** „Die politische Partei hat dem Rechnungshof zum Zweck der öffentlichen Information über die Finanzierung politischer Parteien durch private Mittel in einem offenen und maschinenlesbaren standardisierten Format spätestens vier Wochen nach Ablauf eines Kalenderjahres die eingelangten Einzelspenden über € 150,- unter Nennung des Namens des Spenders, des Datums des Eingangs der Spende, der Höhe und des konkreten Spendenempfängers (Gliederung, nahestehende Organisation, Personenkomitee, Abgeordneter oder Wahlwerber) zu melden.“
  **Satz 2:** „Bei Einzelspenden, die den Betrag von € 500,- übersteigen ist zusätzlich die Postleitzahl der Wohnadresse oder der Geschäftsanschrift des jeweiligen Spenders zu erheben und dem Rechnungshof zu melden.“
* **§ 6 Abs 3 Satz 1 PartG:** „Zwischen Stichtag der Wahl zum Nationalrat oder dem Europäischen Parlament und Wahltag sind einzelne Geldspenden über € 2.500,- dem Rechnungshof unter Nennung des Namens und der Anschrift des Spenders, dem Datum des Eingangs der Spende, der Höhe und des konkreten Spendenempfängers (Gliederung, nahestehende Organisation, Personenkomitee, Abgeordneter oder Wahlwerber) unverzüglich zu melden.“
* **§ 5 Abs 4a PartG:** „In einer Anlage zum Rechenschaftsbericht hat jede politische Partei zum Zweck der öffentlichen Information über die Finanzierung politischer Parteien durch private Mittel gesondert 1. Mitgliedsbeiträge an eine politische Partei und ihre Gliederungen oder an eine nahestehende Organisation oder an ein Personenkomitee ab einem Betrag von € 5.000,- pro Kalenderjahr unter Nennung des Namens des Mitgliedes und der Höhe des Beitrages, […] und 3. Erträge aus Geldspenden (§ 2 Z 5), Spenden in Form von lebenden Subventionen (§ 2 Z 5) und Spenden in Form von Sachleistungen (§ 2 Z 5) ab einem Gesamtwert der Spende von € 500,- pro Jahr und Spender, unter Nennung des Namens und der Postleitzahl der Wohnadresse oder Geschäftsanschrift des Spenders, […] auszuweisen.“
* **§ 5 Abs 7 Satz 3 PartG:** „Die Meldung an den Rechnungshof hat in einem maschinenlesbaren und offenen Dateiformat bis zum 30. September des folgenden Jahres zu erfolgen und kann vom Rechnungshof im Falle eines begründeten Ersuchens der Partei oder aus eigenem um eine Nachfrist von bis zu drei Monaten verlängert werden.“
* **§ 5 Abs 8 PartG:** „Sämtliche Bücher und Aufzeichnungen sowie die zu den Büchern und Aufzeichnungen gehörigen Belege sind sieben Jahre geordnet aufzubewahren. Die Frist beginnt hinsichtlich sämtlicher Bücher und Aufzeichnungen eines Rechenschaftsjahres mit jenem Datum, zu dem der jährliche Rechenschaftsbericht über das Rechenschaftsjahr gemäß § 5 Abs. 7 letzter Satz erster Fall an den Rechnungshof zu übermitteln ist.“
* **§ 4 Abs 2 Satz 1 und 2 PartG:** „Jede politische Partei, die aufgrund einer Wahl zum Nationalrat oder zum Europäischen Parlament Anspruch auf Förderungen nach dem Parteien-Förderungsgesetz 2012, BGBl. I Nr. 57/2012, hat, hat innerhalb von sechs Monaten nach dem Wahltag einen Wahlwerbungsbericht über die Wahlwerbungsaufwendungen gemäß Abs. 1 zu erstellen und in einem offenen und maschinenlesbaren standardisierten Format dem Rechnungshof zu übermitteln. Die Frist zur Übermittlung des Wahlwerbungsberichts kann vom Rechnungshof im Falle eines begründeten Ersuchens der Partei oder aus eigenem um bis zu vier Wochen verlängert werden.“
* **§ 4a Satz 1 PartG:** „Die gesetzlichen beruflichen Vertretungen (Art. 127b Abs. 1 B-VG), haben dem Rechnungshof und den zu ihrer Aufsicht berufenen Organen des Bundes innerhalb von vier Wochen gerechnet ab dem Wahltag die über den gewöhnlichen Betrieb hinausgehenden Aufwendungen unter sinngemäßer Anwendung des § 4 Abs. 3 Z 1 bis 5 und 8 für den Zeitraum zwischen dem Stichtag der Wahl und dem Wahltag zum Nationalrat oder dem Europäischen Parlament zu melden oder zu melden, dass keine über den gewöhnlichen Betrieb hinausgehenden Aufwendungen getätigt wurden.“
* **§ 7 Abs 1 PartG:** „In einer Anlage zum Rechenschaftsbericht hat jede politische Partei ihre Erträge aus Sponsoring, […] deren Gesamtbetrag in einem Kalenderjahr den Betrag von € 7.500,- übersteigt, unter Angabe des Namens und der Anschrift des Sponsors […] gesondert auszuweisen“. **Abs 2:** „Ebenso sind die Erträge einer politischen Partei aus Inseraten, […] soweit diese Erträge pro Inserat den Betrag von € 2.500,- übersteigen, unter Angabe des Namens und der Anschrift des Inserenten und unter Nennung des Mediums, in dem das Inserat erschienen ist, […] gesondert auszuweisen.“
* **§ 10 Abs 3 Satz 1 PartG:** „Die übermittelten Rechenschaftsberichte sind samt der Anlage zu den Gliederungen (§ 5 Abs. 1), […] auf der Website des Rechnungshofs am 1. Jänner des auf das Berichtsjahr zweitfolgenden Jahres mit dem Hinweis auf eine allenfalls noch anhängige Prüfung zu veröffentlichen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "PartG 2012 §5" --gericht Vwgh --text` (7 Treffer, alle gelesen: Rechenschaftspflicht, Zurechnung der Gliederungen und Geldbußen nach der Fassung vor 2023, keiner zu den Fristen) und `ris.py judikatur "PartG 2012 §6" --gericht Vfgh` (kein Treffer).
* **VwGH Ro 2023/03/0029** (ECLI:AT:VWGH:2023:RO2023030029.J05): „Die - im dritten Abschnitt des PartG 2012 (§§ 5 bis 7) normierte - Rechenschaftspflicht von politischen Parteien dient der Transparenz der Parteienfinanzierung“. Eine Aussage zu den Fristen enthält der Rechtssatz nicht.

## Befunde

* **Ein Termin, vier Fristen (`fristen_beispiel_2026`):** Das Berichtsjahr 2026 verlangt die Spendenmeldung bis 28. Jänner 2027 (vier Wochen nach Ablauf des Kalenderjahres), den Rechenschaftsbericht bis 30. September 2027, mit Nachfrist bis 30. Dezember 2027, und die Veröffentlichung durch den Rechnungshof am 1. Jänner 2028.
* **Die Nachfrist reicht nie über die Veröffentlichung (`nachfrist_vor_veroeffentlichung`, für jedes Berichtsjahr `nachfrist_vor_veroeffentlichung_allgemein`):** Auch mit der längsten Verlängerung (drei Monate) liegt das Ende vor dem 1. Jänner des zweitfolgenden Jahres; das Ende der Nachfrist ist für jedes Jahr der 30. Tag des Monats 9 bis 12 des Folgejahres (`nachfrist_geschlossen`), die Klemmregel greift nie. Nach dem Modell (Nachfrist in ganzen Monaten, Deckel bei drei Monaten; § 5 Abs 7 Satz 3 sagt „bis zu drei Monaten“). Mehr gewährte Monate machen aus einer nicht verspäteten Übermittlung nie eine verspätete (`nicht_verspaetet_mono`); verspätet ist sie genau, wenn sie nach dem Ende der Nachfrist eingeht (`verspaetet_gdw`).
* **Der Wahlwerbungsbericht wird sechs Monate nach dem Wahltag fällig, die Verlängerung ist auf vier Wochen begrenzt (`verlaengerung_begrenzt`):** Das Gesetz sagt „bis zu vier Wochen“; das Modell deckelt die vom Rechnungshof gewährten Tage mit 28.
* **Drei Spendenschwellen, drei Zahlen (`schwellen_2026`):** Einzelspenden über 180 Euro werden dem Rechnungshof gemeldet (Abs 2), über 580 Euro mit Postleitzahl, im Rechenschaftsbericht erscheint ein Spender mit mindestens 500 Euro im Jahr und im Wahlkampf wird jede Geldspende über 2 500 Euro sofort gemeldet. Die Schwellen in Abs 2 wachsen mit der Valorisierung, die in § 5 Abs 4a und § 6 Abs 3 stehen im Wortlaut (nicht in § 14 Abs 2 genannt).

## Nicht modelliert

* Die Rechtslage für Spenden vor dem 1. Juli 2025: § 6 Abs 2 verlangte bis 30. Juni 2025 die Meldung spätestens vier Wochen nach Ablauf eines Kalendervierteljahres (RIS, Fassung 30. 6. 2025, nicht des Kalenderjahres); die Fassung des Budgetbegleitgesetzes 2025 (BGBl. I Nr. 25/2025, § 16 Abs 12: in Kraft 1. 7. 2025)
  macht daraus das Kalenderjahr. `spendenmeldungFrist` gilt nur für Kalenderjahre ab 2026; wie die Meldung für Spenden des Jahres 2025 zu berechnen ist (Übergang mitten im Jahr), sagt das Gesetz nicht.
* Wer zur Meldung verpflichtet ist: der Wahlwerbungsbericht nur für Parteien mit Anspruch auf Förderung nach dem PartFörG aufgrund der Wahl (§ 4 Abs 2), der Rechenschaftsbericht nur für Parteien, die im Berichtsjahr im Nationalrat, in einem Landtag oder im Europäischen Parlament vertreten waren (§ 5 Abs 1);
  die Fristfunktionen setzen die Pflicht voraus.
* Die Fristberechnung: Das PartG ordnet keine an. „Vier Wochen nach Ablauf eines Kalenderjahres“ rechnet das Modell als 28 Tage nach dem 31. Dezember, Monatsfristen mit Klemmregel (`Datum.plusMonate`), ohne Verschiebung bei Samstag, Sonntag oder Feiertag. Ob für die Meldung an den Rechnungshof die Regel des § 33 Abs 2 AVG gilt, ist hier nicht entschieden.
* Nachfristen, die nicht in ganzen Monaten bemessen sind (Wochen, festes Datum): `gewaehrteMonate` kennt nur ganze Monate; jede solche Nachfrist endet spätestens mit der dreimonatigen.
* Der Inhalt der Berichte (§ 4 Abs 3, § 5 Abs 3 bis 6a), Prüfung durch den Wirtschaftsprüfer (§§ 8, 9), Prüfung durch den Rechnungshof (§ 10 Abs 4 bis 9), Veröffentlichungen (§ 7a); die Verlängerung ist Ermessen des Rechnungshofs und kommt als Eingabe (`gewaehrteMonate`, `gewaehrteTage`).
* Ob ein bestimmter Betrag Einzelspende, Jahressumme oder Mitgliedsbeitrag ist; `Spende` und Summen sind Eingaben.
* Die Rechtsfolge einer versäumten Frist steht in `PartG.Sanktionen`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PartG.Meldung

open AustrianLawLean.Grundlagen
open AustrianLawLean.PartG.Valorisierung

/-! ## Spenden -/

/-- § 6 Abs 2 Satz 1 PartG: bis wann die Einzelspenden eines Kalenderjahres dem Rechnungshof zu melden sind: vier Wochen (28 Tage) nach Ablauf des Kalenderjahres, also der 28. Jänner des Folgejahres. -/
def spendenmeldungFrist (kalenderjahr : Nat) : Datum := (⟨kalenderjahr, 12, 31⟩ : Datum).plusTage 28

/-- § 6 Abs 2 Satz 1 PartG: Eine Einzelspende (Betrag in Cent) ist dem Rechnungshof mit Namen zu melden, wenn sie über der Meldeschwelle des Jahres liegt („über € 150,-“, valorisiert). -/
def meldepflichtig (b : Betraege) (betrag : Nat) : Bool := decide (b.meldeschwelle < betrag)

/-- § 6 Abs 2 Satz 2 PartG: Bei Einzelspenden über der Postleitzahl-Schwelle des Jahres („über € 500,-“, valorisiert) ist zusätzlich die Postleitzahl zu erheben und zu melden. -/
def plzPflichtig (b : Betraege) (betrag : Nat) : Bool := decide (b.plzSchwelle < betrag)

/-- § 6 Abs 3 PartG: Zwischen dem Stichtag der Wahl und dem Wahltag ist jede einzelne Geldspende über 2 500 Euro (nicht valorisiert: § 6 Abs 3 steht nicht in § 14 Abs 2) unverzüglich zu melden; `geldspende` ist
    falsch bei Sach- und Personalleistungen, die Abs 3 nicht erfasst. -/
def wahlkampfMeldepflichtig (geldspende : Bool) (betrag : Nat) : Bool := geldspende && decide (250000 < betrag)

/-- § 5 Abs 4a Z 3 PartG: Spenden eines Spenders sind im Rechenschaftsbericht auszuweisen ab einem Gesamtwert von 500 Euro pro Jahr (nicht valorisiert), also bei mindestens 500 Euro. -/
def ausweisSpender (summeImJahr : Nat) : Bool := decide (50000 ≤ summeImJahr)

/-- § 5 Abs 4a Z 1 PartG: Mitgliedsbeiträge sind mit Namen auszuweisen ab 5 000 Euro pro Kalenderjahr (nicht valorisiert), also bei mindestens 5 000 Euro. -/
def ausweisMitgliedsbeitrag (summeImJahr : Nat) : Bool := decide (500000 ≤ summeImJahr)

/-- § 7 Abs 1 PartG: Sponsoring ist gesondert auszuweisen, wenn der Gesamtbetrag im Kalenderjahr die Schwelle (7 500 Euro, valorisiert) übersteigt. -/
def ausweisSponsoring (b : Betraege) (gesamtImJahr : Nat) : Bool := decide (b.sponsoringSchwelle < gesamtImJahr)

/-- § 7 Abs 2 PartG: Der Ertrag aus einem Inserat ist gesondert auszuweisen, wenn er pro Inserat die Schwelle (2 500 Euro, valorisiert) übersteigt. -/
def ausweisInserat (b : Betraege) (ertragJeInserat : Nat) : Bool := decide (b.inseratSchwelle < ertragJeInserat)

/-! ## Berichte -/

/-- § 5 Abs 7 Satz 3 PartG: der Rechenschaftsbericht für das Berichtsjahr ist bis zum 30. September des folgenden Jahres zu übermitteln. -/
def rechenschaftsberichtFrist (berichtsjahr : Nat) : Datum := ⟨berichtsjahr + 1, 9, 30⟩

/-- § 5 Abs 7 Satz 3 PartG: die Frist mit einer Nachfrist von `gewaehrteMonate` Monaten (der Rechnungshof kann bis zu drei Monate gewähren; das Modell deckelt bei 3). -/
def rechenschaftsberichtFristMitNachfrist (berichtsjahr gewaehrteMonate : Nat) : Datum :=
  (rechenschaftsberichtFrist berichtsjahr).plusMonate (min 3 gewaehrteMonate)

/-- Der Stand einer Übermittlung gegenüber der Frist. -/
inductive Termin where
  /-- Bis zum Ende der gesetzlichen Frist eingelangt. -/
  | rechtzeitig
  /-- Erst in der vom Rechnungshof gewährten Nachfrist eingelangt (§ 5 Abs 7 Satz 3, § 4 Abs 2 Satz 2). -/
  | inNachfrist
  /-- Nach Fristende und Nachfrist eingelangt: Folgen in `PartG.Sanktionen`. -/
  | verspaetet
  deriving DecidableEq, Repr

/-- § 5 Abs 7 PartG: Termin einer Übermittlung des Rechenschaftsberichts, der am Tag `eingelangt` beim Rechnungshof eingelangt ist; `gewaehrteMonate` ist die vom Rechnungshof gewährte Nachfrist (0, wenn keine). -/
def rechenschaftsberichtTermin (berichtsjahr gewaehrteMonate : Nat) (eingelangt : Datum) : Termin :=
  if eingelangt.le (rechenschaftsberichtFrist berichtsjahr) then .rechtzeitig
  else if eingelangt.le (rechenschaftsberichtFristMitNachfrist berichtsjahr gewaehrteMonate) then .inNachfrist
  else .verspaetet

/-- § 10 Abs 3 Satz 1 PartG: der Rechnungshof veröffentlicht den Rechenschaftsbericht am 1. Jänner des auf das Berichtsjahr zweitfolgenden Jahres. -/
def veroeffentlichung (berichtsjahr : Nat) : Datum := ⟨berichtsjahr + 2, 1, 1⟩

/-- § 5 Abs 8 PartG: Bücher, Aufzeichnungen und Belege eines Rechenschaftsjahres sind sieben Jahre ab dem Tag aufzubewahren, zu dem der Bericht ohne Nachfrist zu übermitteln ist (§ 5 Abs 7 letzter Satz erster Fall): Ende nach
    sieben Jahren (`Datum.plusJahre`, Lesart zur Berechnung des Endes: wie bei einer Frist „nach“ einem Ereignis, § 902 Abs 2 ABGB, der 30. September; da das Gesetz sagt, die Frist „beginnt mit“ diesem Datum, könnte der Tag selbst
    mitzählen und die Frist am 29. September enden). -/
def aufbewahrungBis (berichtsjahr : Nat) : Datum := (rechenschaftsberichtFrist berichtsjahr).plusJahre 7

/-- § 4 Abs 2 Satz 1 PartG: der Wahlwerbungsbericht ist innerhalb von sechs Monaten nach dem Wahltag zu übermitteln. Monatsfrist mit Klemmregel. -/
def wahlwerbungsberichtFrist (wahltag : Datum) : Datum := wahltag.plusMonate 6

/-- § 4 Abs 2 Satz 2 PartG: die Frist, verlängert um die vom Rechnungshof gewährten Tage; das Gesetz erlaubt „bis zu vier Wochen“, das Modell deckelt bei 28 Tagen. -/
def wahlwerbungsberichtFristMitNachfrist (wahltag : Datum) (gewaehrteTage : Nat) : Datum :=
  (wahlwerbungsberichtFrist wahltag).plusTage (min 28 gewaehrteTage)

/-- § 4a PartG: Meldung der gesetzlichen beruflichen Vertretungen innerhalb von vier Wochen gerechnet ab dem Wahltag: 28 Tage nach dem Wahltag. -/
def berufsvertretungMeldeFrist (wahltag : Datum) : Datum := wahltag.plusTage 28

/-! ## Sätze -/

/-- Die längste Nachfrist (drei Monate) liegt vor der Veröffentlichung am 1. Jänner des zweitfolgenden Jahres: Der Rechnungshof kann also nie so verlängern, dass der Bericht erst nach seiner Veröffentlichung abzugeben wäre (geprüft für die Jahre 2020 bis 2040; für jedes Jahr: `nachfrist_vor_veroeffentlichung_allgemein`). -/
theorem nachfrist_vor_veroeffentlichung :
    (List.range 21).all (fun i => (rechenschaftsberichtFristMitNachfrist (2020 + i) 3).lt (veroeffentlichung (2020 + i))) = true := by
  decide

/-- **Das Ende der Nachfrist in geschlossener Form, für jedes Berichtsjahr und jede gewährte Zahl von Monaten:**
    `rechenschaftsberichtFristMitNachfrist` liegt im Folgejahr des Berichtsjahres, am 30. Tag des Monats
    `9 + min 3 gewaehrteMonate`, also am 30. September, 30. Oktober, 30. November oder 30. Dezember. Die Klemmregel
    greift hier nie, weil Oktober und Dezember 31 Tage haben und September und November 30. Allgemeiner Satz zu
    `nachfrist_vor_veroeffentlichung` (der Satz dort ist nur für 2020 bis 2040 geprüft). -/
theorem nachfrist_geschlossen (j m : Nat) :
    rechenschaftsberichtFristMitNachfrist j m = ⟨j + 1, 9 + min 3 m, 30⟩ := by
  have h : min 3 m = 0 ∨ min 3 m = 1 ∨ min 3 m = 2 ∨ min 3 m = 3 := by omega
  simp only [rechenschaftsberichtFristMitNachfrist, rechenschaftsberichtFrist, Datum.plusMonate]
  rcases h with h | h | h | h <;> rw [h] <;> simp [Datum.tageImMonat]

/-- **Die Nachfrist reicht für jedes Berichtsjahr und jede gewährte Zahl von Monaten vor die Veröffentlichung:** Das Ende der
    Frist (mit höchstens drei Monaten) liegt vor dem 1. Jänner des zweitfolgenden Jahres. Anders als
    `nachfrist_vor_veroeffentlichung` ohne Beschränkung auf Jahre; der Rechnungshof kann die Frist also nie so
    weit verlängern, dass sie erst nach der Veröffentlichung nach § 10 Abs 3 Satz 1 PartG endet (Folge des
    Modells: Nachfrist in ganzen Monaten, bei drei Monaten gedeckelt). -/
theorem nachfrist_vor_veroeffentlichung_allgemein (j m : Nat) :
    (rechenschaftsberichtFristMitNachfrist j m).lt (veroeffentlichung j) = true := by
  rw [nachfrist_geschlossen]
  simp [Datum.lt, veroeffentlichung]

/-- Hilfssatz: Ein Eingang, der nicht nach dem Ende einer Nachfrist von `k` Monaten liegt, liegt auch nicht nach dem
    Ende einer längeren Nachfrist (Monat `9 + k`, Tag 30 im Folgejahr; als Ende einer Nachfrist nur für `k ≤ 3`, der Satz selbst gilt für jedes `k ≤ k'`). -/
theorem le_nachfrist_mono (j k k' : Nat) (e : Datum) (h : k ≤ k')
    (he : e.le ⟨j + 1, 9 + k, 30⟩ = true) : e.le ⟨j + 1, 9 + k', 30⟩ = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at he ⊢
  omega

/-- **Mehr Nachfrist macht nichts verspätet:** Für jedes Berichtsjahr und jeden Eingang gilt: Ist die Übermittlung
    mit `m` gewährten Monaten nicht verspätet, so ist sie es mit jeder größeren Zahl `m'` auch nicht. -/
theorem nicht_verspaetet_mono (j m m' : Nat) (e : Datum) (h : m ≤ m')
    (hv : rechenschaftsberichtTermin j m e ≠ .verspaetet) :
    rechenschaftsberichtTermin j m' e ≠ .verspaetet := by
  have h1 : min 3 m ≤ min 3 m' := by omega
  unfold rechenschaftsberichtTermin at hv ⊢
  rw [nachfrist_geschlossen] at hv
  rw [nachfrist_geschlossen]
  by_cases hc : e.le (rechenschaftsberichtFrist j) = true
  · simp [hc]
  · by_cases hd : e.le ⟨j + 1, 9 + min 3 m, 30⟩ = true
    · simp [hc, le_nachfrist_mono j _ _ e h1 hd]
    · simp [hc, hd] at hv

/-- Genau dann verspätet, wenn der Eingang nach dem Ende der Nachfrist liegt, für jedes Berichtsjahr und jede
    Nachfrist: Der Rechenschaftsbericht ist `verspaetet`, wenn das Ende der Nachfrist (`rechenschaftsberichtFristMitNachfrist`)
    vor dem Eingang liegt. -/
theorem verspaetet_gdw (j m : Nat) (e : Datum) :
    rechenschaftsberichtTermin j m e = .verspaetet ↔
      (rechenschaftsberichtFristMitNachfrist j m).lt e = true := by
  have hle : ∀ x : Datum, e.le x = true ↔ ¬ x.lt e = true := by
    intro x
    simp only [Datum.le, Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    omega
  have hmono : (rechenschaftsberichtFrist j).le (rechenschaftsberichtFristMitNachfrist j m) = true := by
    rw [nachfrist_geschlossen]
    simp [rechenschaftsberichtFrist, Datum.le]
    omega
  unfold rechenschaftsberichtTermin
  by_cases hc : e.le (rechenschaftsberichtFrist j) = true
  · have hc2 : e.le (rechenschaftsberichtFristMitNachfrist j m) = true := by
      have := hmono
      simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hc this ⊢
      omega
    rw [hle] at hc2
    simp [hc, hc2]
  · by_cases hd : e.le (rechenschaftsberichtFristMitNachfrist j m) = true
    · rw [hle] at hd
      simp [hc, hle, hd]
    · rw [hle] at hd
      have hd' := Classical.not_not.mp hd
      simp [hc, hle, hd']

/-- Beispiele für `nachfrist_geschlossen` und `nachfrist_vor_veroeffentlichung_allgemein`: Berichtsjahr 2026 (Fristende
    30. September 2027) und ein Jahr weit außerhalb der geprüften Spanne (2100); 2026 ohne Nachfrist und mit sieben
    gewährten Monaten (gedeckelt auf drei), 2100 mit zwei und mit drei Monaten. -/
theorem nachfrist_allgemein_beispiele :
    rechenschaftsberichtFristMitNachfrist 2026 0 = ⟨2027, 9, 30⟩ ∧
    rechenschaftsberichtFristMitNachfrist 2026 7 = ⟨2027, 12, 30⟩ ∧
    rechenschaftsberichtFristMitNachfrist 2100 2 = ⟨2101, 11, 30⟩ ∧
    (rechenschaftsberichtFristMitNachfrist 2100 3).lt (veroeffentlichung 2100) = true := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [nachfrist_geschlossen]; rfl
  · rw [nachfrist_geschlossen]; rfl
  · rw [nachfrist_geschlossen]; rfl
  · exact nachfrist_vor_veroeffentlichung_allgemein 2100 3

/-- Beispiele für `nicht_verspaetet_mono` und `verspaetet_gdw` (Berichtsjahr 2026): Ein Eingang am 15. Oktober 2027 ist mit
    einem Monat Nachfrist nicht verspätet (Ende 30. Oktober 2027) und mit drei Monaten daher auch nicht; ohne
    Nachfrist ist er verspätet, und das Ende der Nachfrist (30. September 2027) liegt vor dem Eingang. Grenze mit drei
    Monaten: 30. Dezember 2027 noch in der Nachfrist, 31. Dezember 2027 verspätet. -/
theorem nachfrist_monoton_beispiel :
    rechenschaftsberichtTermin 2026 1 ⟨2027, 10, 15⟩ ≠ .verspaetet ∧
    rechenschaftsberichtTermin 2026 3 ⟨2027, 10, 15⟩ ≠ .verspaetet ∧
    rechenschaftsberichtTermin 2026 0 ⟨2027, 10, 15⟩ = .verspaetet ∧
    (rechenschaftsberichtFristMitNachfrist 2026 0).lt ⟨2027, 10, 15⟩ = true ∧
    rechenschaftsberichtTermin 2026 3 ⟨2027, 12, 30⟩ = .inNachfrist ∧
    rechenschaftsberichtTermin 2026 3 ⟨2027, 12, 31⟩ = .verspaetet := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact fun h => by cases h <;> contradiction
  · exact nicht_verspaetet_mono 2026 1 3 _ (by omega) (by decide)
  · exact (verspaetet_gdw 2026 0 _).2 (by decide)
  · decide
  · decide
  · decide

/-- Die gewährte Nachfrist ist gedeckelt: Wer mehr als drei Monate gewährt, erhält trotzdem nur drei (Modell des „bis zu drei Monate“); ebenso 28 Tage beim Wahlwerbungsbericht. -/
theorem verlaengerung_begrenzt (j m : Nat) (w : Datum) (t : Nat) :
    rechenschaftsberichtFristMitNachfrist j (m + 3) = rechenschaftsberichtFristMitNachfrist j 3 ∧
    wahlwerbungsberichtFristMitNachfrist w (t + 28) = wahlwerbungsberichtFristMitNachfrist w 28 := by
  constructor
  · simp only [rechenschaftsberichtFristMitNachfrist]
    have : min 3 (m + 3) = min 3 3 := by omega
    rw [this]
  · simp only [wahlwerbungsberichtFristMitNachfrist]
    have : min 28 (t + 28) = min 28 28 := by omega
    rw [this]

/-- Die Spendenmeldung 2026 ist am 28. Jänner 2027 fällig, der Rechenschaftsbericht 2026 am 30. September 2027 (mit drei Monaten Nachfrist am 30. Dezember 2027), die Veröffentlichung am 1. Jänner 2028. -/
theorem fristen_beispiel_2026 :
    spendenmeldungFrist 2026 = ⟨2027, 1, 28⟩ ∧ rechenschaftsberichtFrist 2026 = ⟨2027, 9, 30⟩ ∧
    rechenschaftsberichtFristMitNachfrist 2026 3 = ⟨2027, 12, 30⟩ ∧ veroeffentlichung 2026 = ⟨2028, 1, 1⟩ ∧
    aufbewahrungBis 2026 = ⟨2034, 9, 30⟩ := by
  decide +kernel

/-- Termin des Rechenschaftsberichts 2026: am 30. September 2027 rechtzeitig, am 15. Oktober 2027 nur mit Nachfrist (drei Monate), am 15. Jänner 2028 verspätet auch mit Nachfrist; ohne Nachfrist ist der 15. Oktober 2027 verspätet. Alle drei Ausgänge kommen vor. -/
theorem termin_beispiele :
    rechenschaftsberichtTermin 2026 0 ⟨2027, 9, 30⟩ = .rechtzeitig ∧
    rechenschaftsberichtTermin 2026 3 ⟨2027, 10, 15⟩ = .inNachfrist ∧
    rechenschaftsberichtTermin 2026 3 ⟨2028, 1, 15⟩ = .verspaetet ∧
    rechenschaftsberichtTermin 2026 0 ⟨2027, 10, 15⟩ = .verspaetet := by
  decide

/-- Eine längere gewährte Nachfrist macht nichts verspätet, was vorher rechtzeitig war: `rechtzeitig` bleibt für jeden Eingang am 30. September 2027 bei jeder gewährten Nachfrist, und `verspaetet` mit
    drei Monaten bleibt `verspaetet` mit weniger (Beispiele für 2026). -/
theorem nachfrist_hilft_beispiel :
    (List.range 4).all (fun m => rechenschaftsberichtTermin 2026 m ⟨2027, 9, 30⟩ = .rechtzeitig) = true ∧
    (List.range 4).all (fun m => rechenschaftsberichtTermin 2026 m ⟨2028, 1, 15⟩ = .verspaetet) = true := by
  decide

/-- Ein fiktiver Wahltag am 29. September 2030: Der Wahlwerbungsbericht ist am 29. März 2031 fällig, mit voller Verlängerung am 26. April 2031; die Meldung der gesetzlichen beruflichen Vertretungen am 27. Oktober 2030. -/
theorem wahlwerbungsbericht_beispiel :
    wahlwerbungsberichtFrist ⟨2030, 9, 29⟩ = ⟨2031, 3, 29⟩ ∧
    wahlwerbungsberichtFristMitNachfrist ⟨2030, 9, 29⟩ 28 = ⟨2031, 4, 26⟩ ∧
    berufsvertretungMeldeFrist ⟨2030, 9, 29⟩ = ⟨2030, 10, 27⟩ := by
  decide +kernel

/-- Die Schwellen im Jahr 2026: Eine Einzelspende von 180 Euro ist nicht meldepflichtig, eine von 181 Euro schon; über 580 Euro auch mit Postleitzahl; im Wahlkampf ist eine Geldspende von 2 500 Euro nicht,
    von 2 501 Euro meldepflichtig, eine Sachspende nie; im Rechenschaftsbericht erscheint ein Spender ab 500 Euro im Jahr. Sponsoring über 8 625 Euro und ein Inserat über 2 880 Euro sind auszuweisen. -/
theorem schwellen_2026 :
    meldepflichtig betraege2026 18000 = false ∧ meldepflichtig betraege2026 18100 = true ∧
    plzPflichtig betraege2026 58000 = false ∧ plzPflichtig betraege2026 58100 = true ∧
    wahlkampfMeldepflichtig true 250000 = false ∧ wahlkampfMeldepflichtig true 250100 = true ∧
    wahlkampfMeldepflichtig false 1000000 = false ∧
    ausweisSpender 49999 = false ∧ ausweisSpender 50000 = true ∧
    ausweisMitgliedsbeitrag 499999 = false ∧ ausweisMitgliedsbeitrag 500000 = true ∧
    ausweisSponsoring betraege2026 862500 = false ∧ ausweisSponsoring betraege2026 862600 = true ∧
    ausweisInserat betraege2026 288000 = false ∧ ausweisInserat betraege2026 288100 = true := by
  decide

end AustrianLawLean.PartG.Meldung
