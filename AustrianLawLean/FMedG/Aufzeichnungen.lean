import AustrianLawLean.FMedG.Spende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Medizinisch unterstützte Fortpflanzung: Aufbewahrung der Unterlagen, Auskunft und Meldungen (§§ 15, 18, 20, 21 FMedG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Fortpflanzungsmedizingesetz, Gesetzesnummer `10003046`). § 15
(`NOR40203414`, seit 25. 5. 2018), § 18 (`NOR40168505`), § 20 (`NOR40168506`), § 21 (`NOR40168507`), seit 24. 2. 2015; § 26 (`NOR40204958`). Frühere
Fassungen: § 15 (`NOR40168502`, 2015 bis 2018), § 19 (`NOR12036066`, bis 30. 6. 2016), § 20 (`NOR12036067`, bis 23. 2. 2015).
Quelle: RIS, CC BY 4.0.

Zitate:
* **§ 15 Abs 3 FMedG:** „Die Aufzeichnungen gemäß Abs. 1 und 2 sind von der Krankenanstalt 30 Jahre lang aufzubewahren. Nach
  Ablauf dieser Frist oder bei früherer Auflösung der Krankenanstalt sind diese Unterlagen dem Landeshauptmann zu übermitteln;
  dieser hat sie auf Dauer aufzubewahren.“
* **§ 18 Abs 3 FMedG:** „Diese Aufzeichnungen und die Zustimmungen nach § 8 Abs. 1 sowie § 13 Abs. 1 sind von der
  Krankenanstalt, der Einrichtung oder vom Facharzt in der Ordinationsstätte 30 Jahre lang aufzubewahren. Nach Ablauf dieser
  Frist oder bei früherer Auflösung der Krankenanstalt oder Ordinationsstätte sind diese Unterlagen dem Landeshauptmann zu
  übermitteln; dieser hat sie auf Dauer aufzubewahren.“
* **§ 20 Abs 2 FMedG:** „Dem mit dem Samen oder den Eizellen einer dritten Person gezeugten Kind ist auf dessen Verlangen
  nach Vollendung des 14. Lebensjahres Einsicht in die Aufzeichnungen nach § 15 Abs. 1 zu gewähren und daraus Auskunft zu
  erteilen. Zum Wohl des Kindes ist in medizinisch begründeten Ausnahmefällen der Person, die mit der gesetzlichen
  Vertretung für die Pflege und Erziehung betraut ist, Einsicht und Auskunft zu erteilen.“
* **§ 20 Abs 2 Satz 2 FMedG (bis 23. 2. 2015):** „Der gesetzliche Vertreter oder der Erziehungsberechtigte kann zum Wohl des
  Kindes in medizinisch begründeten Ausnahmefällen mit pflegschaftsgerichtlicher Genehmigung Einsicht und Auskunft
  verlangen.“
* **§ 20 Abs 3 FMedG:** „Den Gerichten und Verwaltungsbehörden steht das Einsichts- und Auskunftsrecht zu, soweit dies zur
  Erfüllung ihrer Aufgaben in Vollziehung dieses Bundesgesetzes unentbehrlich ist.“
* **§ 21 Abs 1 FMedG:** „Die ärztlichen Leiter der Krankenanstalten, in denen medizinisch unterstützte Fortpflanzungen
  durchgeführt werden, haben jährlich spätestens zum 31. März des jeweils folgenden Kalenderjahres der Gesundheit Österreich
  GmbH auf elektronischem Weg die in Abs. 2 genannten, nicht personenbezogenen Daten zu melden. Die Gesundheit Österreich
  GmbH hat jeweils bis 30. September eine Auswertung dieser Daten vorzunehmen.“

## Geltungsbeginn

* § 15 Abs 3 (die 30 Jahre für die Spenderunterlagen) steht erst seit dem 25. 5. 2018 im Gesetz (§ 26 Abs 7); die Fassung
  davor (`NOR40168502`) und die von 1992 nennen keine Frist. § 18 Abs 3 nennt die 30 Jahre seit 1992.
* § 20 Abs 2 in der Fassung 2015 gilt nach § 26 Abs 3 für Fortpflanzungen ab dem 24. 2. 2015. Für ein davor gezeugtes Kind
  bleibt beim Ausnahmefall die pflegschaftsgerichtliche Genehmigung nötig (**Lesart**: § 26 Abs 3 nennt § 20 Abs 1 und 2 und
  knüpft an die Durchführung der Fortpflanzung).
* § 21: Nach § 26 Abs 6 sind die Meldungen „erstmals für das Jahr 2016“ zu erstatten; für die Jahre bis 2015 galt der
  Bericht an den Landeshauptmann nach § 19 (außer Kraft mit 30. 6. 2016).

## Rechtsprechung

* **VGW-101/092/6960/2024** (Verwaltungsgericht Wien, 5. 8. 2024, zu §§ 15, 18 Abs 3 und 20 Abs 2): für Spenden vor dem
  Inkrafttreten keine Pflicht zu Aufzeichnungen nach § 15 und damit zu deren Aufbewahrung; siehe auch `FMedG/Spende.lean`.
* Abfragen (RIS, 25. 12. 2026): `"FMedG §15"` (Justiz, VwGH): kein Treffer; `"FMedG §18"` (Justiz, VwGH): kein Treffer,
  Verwaltungsgerichte nur die Entscheidung oben; `"FMedG §21"` (Justiz, VwGH, Verwaltungsgerichte): kein Treffer.

## Befunde

* **Ein davor gezeugtes Kind braucht die Gerichtsgenehmigung** (`ausnahme_alt_braucht_gericht`): Dieselbe medizinisch
  begründete Ausnahme führt ohne Genehmigung nur bei Fortpflanzungen ab dem 24. 2. 2015 zur Auskunft.
* **31. März 2024 war ein Ostersonntag** (`meldefrist_2024`): Nach § 33 Abs 2 AVG wie nach Art 5 EuFrÜb wäre die Meldung
  für 2023 am 2. 4. 2024 noch rechtzeitig. Ob eine dieser Regeln für die Meldung gilt, lässt das Modul offen.

## Nicht modelliert

* § 15 Abs 1 und 2 und § 18 Abs 1 und 2: der Inhalt der Aufzeichnungen als Katalog.
* § 19 (Datenverarbeitung und Ausschluss der Art 13, 14, 18 und 21 DSGVO), § 20 Abs 1 (Vertraulichkeit), § 21 Abs 2 und 3
  (Datenkatalog und Bericht der Gesundheit Österreich GmbH).
* Der Beginn der 30 Jahre: Das Gesetz nennt ihn nicht; er ist Eingabe. Die Auflösung der Anstalt als Ereignis ebenfalls.
* Ob eine Meldefrist nach § 21 überhaupt eine Verfahrensfrist ist: Das Modell rechnet beide Verschiebungsregeln
  (`Grundlagen.Fristende.endeAvgOderArt5`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 18, 20, 21 FMedG (Aufbewahrung, Auskunft, jährliche Meldung), § 26 Abs 3, 6 und 7 | `ausnahme_alt_braucht_gericht`, `meldefrist_2024`, `vor_2018_keine_frist_nach_15`

namespace AustrianLawLean.FMedG.Aufzeichnungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Aufbewahrung der Unterlagen (§§ 15 Abs 3, 18 Abs 3) -/

/-- Welche Unterlagen. -/
inductive Unterlagen where
  /-- § 15: über Spenderinnen und Spender und die Verwendung. -/
  | spender
  /-- § 18: über die Behandlung samt Zustimmungen. -/
  | behandlung
  deriving DecidableEq, Repr

/-- Was mit den Unterlagen am Stichtag zu geschehen hat. -/
inductive Pflicht where
  | aufbewahren
  | anLandeshauptmannUebermitteln
  /-- Die Fassung am Stichtag nennt keine Frist. -/
  | keineFristImText
  /-- Beginn oder Stichtag vor dem 1. 7. 1992: Das Gesetz galt noch nicht. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- §§ 15 Abs 3 und 18 Abs 3: 30 Jahre ab dem (als Eingabe gegebenen) Beginn, danach oder bei Auflösung Übermittlung. Der
    Jahrestag zählt noch zur Frist (§ 902 Abs 2 ABGB, **Lesart**). Für Beginn oder Stichtag vor dem 1. 7. 1992 (§ 26
    Abs 1) rechnet das Modell nicht. -/
def pflichtAm (u : Unterlagen) (beginn stichtag : Datum) (aufgeloest : Bool) : Pflicht :=
  if !Datum.le ⟨1992, 7, 1⟩ beginn || !Datum.le ⟨1992, 7, 1⟩ stichtag then .nichtModelliert
  else if u = .spender && !Datum.le ⟨2018, 5, 25⟩ stichtag then .keineFristImText
  else if aufgeloest then .anLandeshauptmannUebermitteln
  else if Datum.le stichtag (Datum.plusJahre beginn 30) then .aufbewahren
  else .anLandeshauptmannUebermitteln

/-- **Satz (vor dem 25. 5. 2018, alle Eingaben):** Für die Spenderunterlagen nennt der Text damals keine Frist. -/
theorem vor_2018_keine_frist_nach_15 (b s : Datum) (a : Bool) (hb : Datum.le ⟨1992, 7, 1⟩ b = true)
    (hs : Datum.le ⟨1992, 7, 1⟩ s = true) (h : Datum.le ⟨2018, 5, 25⟩ s = false) :
    pflichtAm .spender b s a = .keineFristImText := by
  simp [pflichtAm, hb, hs, h]

/-- **Satz (30 Jahre, beidseitig):** Beginn 29. 2. 1996: am 28. 2. 2026 noch aufbewahren, am 1. 3. 2026 übermitteln; bei
    Auflösung sofort. Für Spenderunterlagen erst ab dem 25. 5. 2018. -/
theorem dreissig_jahre :
    pflichtAm .behandlung ⟨1996, 2, 29⟩ ⟨2026, 2, 28⟩ false = .aufbewahren ∧
    pflichtAm .behandlung ⟨1996, 2, 29⟩ ⟨2026, 3, 1⟩ false = .anLandeshauptmannUebermitteln ∧
    pflichtAm .behandlung ⟨2020, 1, 1⟩ ⟨2020, 1, 2⟩ true = .anLandeshauptmannUebermitteln ∧
    pflichtAm .spender ⟨2018, 1, 1⟩ ⟨2018, 5, 24⟩ false = .keineFristImText ∧
    pflichtAm .spender ⟨2018, 1, 1⟩ ⟨2018, 5, 25⟩ false = .aufbewahren ∧
    pflichtAm .behandlung ⟨1992, 6, 30⟩ ⟨2026, 1, 1⟩ false = .nichtModelliert ∧
    pflichtAm .behandlung ⟨1992, 7, 1⟩ ⟨1992, 7, 1⟩ false = .aufbewahren := by
  decide

/-! ## Auskunft an die mit Pflege und Erziehung betraute Person (§ 20 Abs 2 Satz 2) -/

/-- Ergebnis für den Ausnahmefall. -/
inductive Ausnahme where
  | erteilen
  | nurMitPflegschaftsgericht
  | keineAuskunft
  | offen
  /-- Fortpflanzung vor dem 1. 7. 1992: Das Gesetz galt noch nicht. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 20 Abs 2 Satz 2 mit § 26 Abs 3: nach dem Tag der Fortpflanzung. Die Wertung `medizinischBegruendet` umfasst auch, dass
    die Auskunft zum Wohl des Kindes verlangt ist. -/
def ausnahmeAuskunft (fortpflanzung : Datum) (medizinischBegruendet : Wertung) (gerichtGenehmigt : Bool) : Ausnahme :=
  if !Datum.le ⟨1992, 7, 1⟩ fortpflanzung then .nichtModelliert
  else
    match medizinischBegruendet with
    | .nein => .keineAuskunft
    | .offen => .offen
    | .ja =>
      if Datum.le ⟨2015, 2, 24⟩ fortpflanzung || gerichtGenehmigt then .erteilen
      else .nurMitPflegschaftsgericht

/-- **Satz (ein Tag Unterschied):** Ohne Genehmigung: am 23. 2. 2015 nur mit Gericht, am 24. 2. 2015 erteilen. -/
theorem ausnahme_alt_braucht_gericht :
    ausnahmeAuskunft ⟨2015, 2, 23⟩ .ja false = .nurMitPflegschaftsgericht ∧
    ausnahmeAuskunft ⟨2015, 2, 24⟩ .ja false = .erteilen ∧
    ausnahmeAuskunft ⟨2015, 2, 23⟩ .ja true = .erteilen := by
  decide

/-- Nicht-Leerheit: übrige Ausgänge. -/
theorem fmedg_ausnahme_beispiele :
    ausnahmeAuskunft ⟨2020, 1, 1⟩ .nein false = .keineAuskunft ∧ ausnahmeAuskunft ⟨2020, 1, 1⟩ .offen true = .offen ∧
    ausnahmeAuskunft ⟨1992, 6, 30⟩ .ja true = .nichtModelliert ∧
    ausnahmeAuskunft ⟨1992, 7, 1⟩ .ja true = .erteilen := by
  decide

/-! ## Jährliche Meldung (§ 21, davor § 19) -/

/-- Wem und wann gemeldet wird. -/
inductive Meldung where
  /-- § 19 alt: Bericht an den Landeshauptmann, Termin der 31. März `jahr`. -/
  | landeshauptmann (termin : Datum)
  /-- § 21: Meldung an die Gesundheit Österreich GmbH, Termin und Ende der Auswertung. -/
  | goeg (termin auswertungBis : Datum)
  /-- Keine Meldung nach diesen Bestimmungen (Jahre vor 1992; Fachärzte ab dem Jahr 2016). -/
  | keine
  deriving DecidableEq, Repr

/-- Wer behandelt hat. -/
inductive Melder where
  /-- Der ärztliche Leiter einer Krankenanstalt, in der Behandlungen durchgeführt werden. -/
  | krankenanstalt
  /-- Ein Facharzt, der in der Ordination die Insemination mit dem Samen des Partners anwendet. -/
  | facharztInsemination
  deriving DecidableEq, Repr

/-- § 21 Abs 1 mit § 26 Abs 6; davor § 19 Abs 1 (dort auch die Fachärzte). -/
def meldung (wer : Melder) (kalenderjahr : Nat) : Meldung :=
  if kalenderjahr < 1992 then .keine
  else if kalenderjahr ≥ 2016 && wer == .facharztInsemination then .keine
  else if kalenderjahr < 2016 then .landeshauptmann ⟨kalenderjahr + 1, 3, 31⟩
  else .goeg ⟨kalenderjahr + 1, 3, 31⟩ ⟨kalenderjahr + 1, 9, 30⟩

/-- **Satz (Grenze):** Für 2015 noch der Bericht an den Landeshauptmann, für 2016 erstmals die Meldung. -/
theorem meldung_wechsel :
    meldung .krankenanstalt 2015 = .landeshauptmann ⟨2016, 3, 31⟩ ∧
    meldung .facharztInsemination 2015 = .landeshauptmann ⟨2016, 3, 31⟩ ∧
    meldung .krankenanstalt 2016 = .goeg ⟨2017, 3, 31⟩ ⟨2017, 9, 30⟩ ∧
    meldung .facharztInsemination 2016 = .keine ∧ meldung .krankenanstalt 1991 = .keine ∧
    meldung .krankenanstalt 1992 = .landeshauptmann ⟨1993, 3, 31⟩ := by
  decide

/-- **Satz (Ostern 2024):** Der 31. 3. 2024 war Ostersonntag, der 1. 4. Ostermontag: Wenn § 33 Abs 2 AVG oder Art 5
    EuFrÜb gilt, endet die Frist am 2. 4. 2024 und ist am 3. 4. versäumt. -/
theorem meldefrist_2024 :
    Grundlagen.Fristende.rechtzeitigAvgOderArt5 ⟨2024, 3, 31⟩ ⟨2024, 4, 2⟩ = .ja ∧
    Grundlagen.Fristende.rechtzeitigAvgOderArt5 ⟨2024, 3, 31⟩ ⟨2024, 4, 3⟩ = .nein := by
  decide +kernel

end AustrianLawLean.FMedG.Aufzeichnungen
