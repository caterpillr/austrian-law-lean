import AustrianLawLean.Grundlagen.Lebensalter

/-!
# E-GovG: Registrierung des E-ID, Alter, Fremde, Gültigkeit des Zertifikats und Speicherdauer (§ 4 Abs 6, § 4a E-GovG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. E-Government-Gesetz (E-GovG, BGBl. I Nr. 10/2004, zuletzt geändert durch BGBl. I Nr. 117/2024,
Gesetzesnummer 20003230): § 4 (`NOR40263221`), § 4a (`NOR40263222`). Eine Abfrage der Paragraphenliste mit den Fassungsdaten 2. Jänner 2027 und 1. Jänner 2030
liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 4a Abs 1 Satz 1 E-GovG:** „Die Registrierung der Funktion E-ID ist für Staatsbürger ab dem vollendeten 14. Lebensjahr im Rahmen der Beantragung eines Reisedokumentes nach dem
  Passgesetz 1992, BGBl. Nr. 839/1992, ausgenommen eines Reisepasses gemäß § 4a des Passgesetzes 1992, von Amts wegen durch die Passbehörde oder durch eine gemäß § 16 Abs. 3 des
  Passgesetzes 1992 ermächtigte Gemeinde vorzunehmen, sofern der Betroffene dieser nicht ausdrücklich widerspricht.“
* **§ 4a Abs 1 Satz 2 E-GovG:** „Darüber hinaus können sie die Registrierung eines E-ID bei der Passbehörde, einer gemäß § 16 Abs. 3 des Passgesetzes 1992 ermächtigten Gemeinde oder der
  Landespolizeidirektion verlangen.“
* **§ 4a Abs 2 E-GovG (Satz 1, 3, 4, 5, 6):** „Die sachliche Zuständigkeit zur Registrierung des E-ID für Fremde kommt der Landespolizeidirektion zu. […] Bei Fremden ist eine Registrierung
  nur dann vorzunehmen, sofern sie über einen ausreichenden Bezug zum Inland verfügen und das 14. Lebensjahr vollendet haben. Insbesondere ist hiefür ein Nachweis über Wohnsitz,
  Beschäftigungsverhältnis oder Geschäftstätigkeit im Inland erforderlich. Für Fremde, die im Inland internationalen Schutz beantragt haben, ist die Registrierung erst nach Zuerkennung
  des Status des Asylberechtigten oder des subsidiär Schutzberechtigten oder der Erteilung eines sonstigen Aufenthaltsrechts zulässig. Für Fremde ohne Hauptwohnsitz im Bundesgebiet darf
  das qualifizierte Zertifikat für elektronische Signaturen gemäß Art. 3 Z 15 eIDAS-VO ab dem Zeitpunkt der Registrierung maximal drei Jahre gültig sein.“
* **§ 4a Abs 4 Satz 1 E-GovG:** „Die Registrierung des E-ID ist nur zulässig, sofern die Identität des Betroffenen eindeutig festgestellt wurde.“
* **§ 4 Abs 6 Satz 1 und 3 E-GovG:** „Nach Maßgabe der technischen Möglichkeiten kann der E-ID-Inhaber Vorname, Familienname, Geburtsdatum und den Bestand weiterer Merkmale gemäß Abs. 5
  letzter Satz einem Dritten gegenüber in vereinfachter Form nachweisen. […] Vorname, Familienname, Geburtsdatum dürfen für längstens zwölf Monate gespeichert werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ra 2023/02/0023, Rechtssatz** (1. 12. 2025, `ECLI:AT:VWGH:2025:RA2023020023.L07`; Normen: E-GovG 2004 § 2 Z 10, § 24 Abs 6, § 4): „Neben anderen Bestimmungen des E-GovG traten die § 2 Z 10 und
  § 4 E-GovG mit der Kundmachung des BGBl. I Nr. 121/2017 in Kraft und finden erst Anwendung, wenn die technischen und organisatorischen Voraussetzungen für den Echtbetrieb des Elektronischen
  Identitätsausweis (E-ID) vorliegen. Dieser Zeitpunkt ist vom Bundesminister für Inneres im Bundesgesetzblatt kundzumachen (§ 24 Abs. 6 E-GovG). Die entsprechende Kundmachung erfolgte am
  28. November 2023 durch das BGBl. II Nr. 340/2023 mit Wirksamkeit ab 5. Dezember 2023. Die Funktion der E-ID ist daher für eine vor diesem Zeitpunkt erfolgte digitale Signatur nicht maßgeblich.
  Bis 4. Dezember 2023 ist die für Bürgerkarten geltende Rechtslage unverändert anzuwenden.“
* **VwGH Ra 2023/02/0023, Rechtssatz** (`ECLI:AT:VWGH:2025:RA2023020023.L06`): „Die Verwendung einer sicheren elektronischen Signatur ermöglichte zunächst zwar den Nachweis der Echtheit eines
  Anbringens, nicht aber eine zweifelsfreie Feststellung der Identität des Einschreiters. Aus diesem Grund wurde das Problem der Identifikation von Personen bei der elektronischen Kommunikation
  mit Behörden durch das E-GovG umfassend geregelt.“

## Befunde

* **Wer darf einen E-ID registrieren lassen (`staatsbuerger_ab_14_amtswegig`, `staatsbuerger_unter_14_nein`):** Staatsbürger ab dem vollendeten 14. Lebensjahr: von Amts wegen im Rahmen der Beantragung eines Reisedokuments
  (ohne Reisepass nach § 4a Passgesetz), sonst auf Verlangen. Für Staatsbürger unter 14 ist die amtswegige Registrierung ausgeschlossen (Wortlaut); ob sie die Registrierung wenigstens verlangen können,
  sagt Abs 1 Satz 2 („sie“) nicht ausdrücklich, anders als Abs 2 für Fremde („und das 14. Lebensjahr vollendet haben“): Das Modell verneint es (`zuJung`, **Lesart**, siehe Annahmen). Der ausdrückliche Widerspruch verhindert nur die amtswegige Registrierung, nicht die Registrierung auf Verlangen (`widerspruch_nur_amtswegig`).
* **Fremde nur auf Verlangen, mit Inlandsbezug und Mindestalter (`fremde_nur_auf_verlangen`):** Es gibt für Fremde keine amtswegige Registrierung (Abs 2 Satz 1 nennt nur die Landespolizeidirektion, Abs 1 Satz 1 nur Staatsbürger);
  ein Schutzverfahren sperrt, bis Status oder Aufenthaltsrecht erteilt sind (`fremde_schutzverfahren_offen`).
* **Das Zertifikat ist bei Fremden ohne Hauptwohnsitz höchstens drei Jahre gültig (`zertifikatBis`):** Für alle anderen sagt das Gesetz keine Höchstdauer.
* **Eine Registrierung ohne festgestellte Identität gibt es nie (`ohne_identitaet_nie`):** Das gilt für beide Gruppen (Abs 4 Satz 1).
* **Das Alter 14 begrenzt nur die Registrierung des E-ID, nicht den elektronischen Verkehr:** Nach VwGH Ro 2022/03/0041 (Rechtssatz, `ECLI:AT:VWGH:2022:RO2022030041.J03`, siehe `EGovG.Verkehr`) schließt das E-GovG
  Minderjährige unter 14 nicht vom elektronischen Verkehr mit öffentlichen Stellen aus; das Modell sagt zu Letzterem nichts.
* **Das Gesetz gilt zeitlich gestaffelt (`eidMassgeblichAb`):** Der E-ID ersetzt die Bürgerkarte erst für Vorgänge ab 5. Dezember 2023 (VwGH Ra 2023/02/0023); davor gilt die Rechtslage der Bürgerkarte.

**Annahmen und Lesarten (Issue-Kandidaten):**
* **Staatsbürger unter 14 auf Verlangen (Abs 1 Satz 2):** Das Modell bezieht „sie“ auf die Staatsbürger ab dem vollendeten 14. Lebensjahr aus Satz 1 und gibt `zuJung` auch für das Verlangen. Der Wortlaut nennt die Grenze
  in Satz 2 nicht; für Fremde steht sie in Abs 2 ausdrücklich. Keine Rechtsprechung; Verordnung nach Abs 6 nicht abgefragt.
* **„Ab dem vollendeten 14. Lebensjahr“ (Abs 1, Abs 2):** Das Modell lässt das Alter am Geburtstag selbst beginnen (`Grundlagen.Datum.vollendetAmAnfang`, Konvention des VwGH für Dauerzustände wie das Alter, 95/08/0240).
  Für die Strafmündigkeit nimmt die Rechtsprechung dagegen den Tag nach dem Geburtstag (OGH RS0103987); für das E-GovG gibt es dazu keine Rechtsprechung, es ist eine **Lesart** (siehe `Grundlagen.Lebensalter`).
* **Höchstens drei Jahre ab der Registrierung (Abs 2):** Das Modell setzt das Ende auf den Tag, der drei Jahre nach dem Tag der Registrierung liegt (`Grundlagen.Datum.plusJahre`), also § 902 Abs 2 ABGB sinngemäß; angeordnet ist das nicht.
* **Zweifelsfälle bei der Identität** (Abs 4 letzter Satz: Landespolizeidirektion, weiteres Verfahren) sind nicht modelliert.

## Nicht modelliert

* Zuständigkeiten (Passbehörde, ermächtigte Gemeinde, Landespolizeidirektion), die Vorab-Datenübermittlung (Abs 3, 30 Tage), das Lichtbild (Abs 4), Aussetzung und Widerruf (Abs 5), die Verordnung nach Abs 6, die Personenbindung (§ 4 Abs 2, 5),
  die Registrierungsdaten (§ 4b).
* Die Beweiskraft des vereinfachten Nachweises (§ 4 Abs 6 letzter Satz) und weitere Merkmale (Abs 6 Satz 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EGovG.Identifikation

open AustrianLawLean.Grundlagen

/-! ## Wann ist der E-ID maßgeblich? -/

/-- Echtbetrieb des E-ID: Wirksamkeit der Kundmachung BGBl. II Nr. 340/2023 ab 5. Dezember 2023 (VwGH Ra 2023/02/0023). -/
def eidMassgeblichAb : Datum := ⟨2023, 12, 5⟩

/-- Gilt für einen Vorgang am Tag `d` das Recht des E-ID (ab 5. Dezember 2023) oder noch das der Bürgerkarte? -/
def eidMassgeblich (d : Datum) : Bool := Datum.le eidMassgeblichAb d

/-- Am 4. Dezember 2023 gilt noch die Bürgerkarte, am 5. Dezember 2023 der E-ID (Rechtssatz VwGH Ra 2023/02/0023, L07). -/
theorem eid_echtbetrieb_5_12_2023 :
    eidMassgeblich ⟨2023, 12, 4⟩ = false ∧ eidMassgeblich ⟨2023, 12, 5⟩ = true := by
  decide

/-! ## Registrierung (§ 4a) -/

/-- Wie die Registrierung des E-ID ausgeht, oder warum sie nicht zulässig ist. -/
inductive Ausgang where
  /-- Von Amts wegen im Rahmen der Beantragung eines Reisedokuments (Abs 1 Satz 1). -/
  | vonAmtsWegen
  /-- Auf Verlangen (Abs 1 Satz 2 oder Abs 2). -/
  | aufVerlangen
  /-- Nicht zulässig: Identität nicht eindeutig festgestellt (Abs 4 Satz 1). -/
  | identitaetNichtFestgestellt
  /-- Nicht zulässig: Staatsbürger oder Fremder noch nicht im vollendeten 14. Lebensjahr (bei Staatsbürgern für die amtswegige Registrierung nach dem Wortlaut, für das Verlangen Lesart, siehe Kopf). -/
  | zuJung
  /-- Nicht zulässig: Fremder ohne ausreichenden Bezug zum Inland (Abs 2 Satz 3). -/
  | keinInlandsbezug
  /-- Nicht zulässig: Fremder, dessen Schutzantrag noch ohne Status oder Aufenthaltsrecht ist (Abs 2 Satz 5). -/
  | schutzverfahrenOffen
  deriving DecidableEq, Repr

/-- Sachverhalt der Registrierung. Es gibt keine Voreinstellung. -/
structure Antrag where
  /-- Staatsbürger (sonst Fremder). -/
  staatsbuerger : Bool
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Tag der Registrierung. -/
  stichtag : Datum
  /-- Die Registrierung erfolgt im Rahmen der Beantragung eines Reisedokuments (ohne Reisepass nach § 4a Passgesetz 1992). -/
  imRahmenReisedokument : Bool
  /-- Ausdrücklicher Widerspruch des Betroffenen. -/
  widerspruch : Bool
  /-- Identität eindeutig festgestellt (Abs 4). -/
  identitaetFestgestellt : Bool
  /-- Fremde: ausreichender Bezug zum Inland (Wohnsitz, Beschäftigung oder Geschäftstätigkeit). -/
  inlandsbezug : Bool
  /-- Fremde: internationaler Schutz beantragt, aber noch weder Status noch sonstiges Aufenthaltsrecht erteilt. -/
  schutzverfahrenOffen : Bool
  deriving Repr

/-- Hat der Betroffene am Stichtag das 14. Lebensjahr vollendet (Lesart: mit Beginn des 14. Geburtstags)? -/
def mindestalter (a : Antrag) : Bool := Datum.vollendetAmAnfang a.geburt a.stichtag 14

/-- § 4a Abs 1, 2 und 4: Ausgang der Registrierung. Die Identität kommt zuerst (Abs 4 gilt für alle), dann das Alter, bei Fremden Inlandsbezug und Schutzverfahren; Staatsbürger werden von Amts wegen
    registriert, wenn die Registrierung im Rahmen eines Reisedokuments erfolgt und kein Widerspruch vorliegt, sonst auf Verlangen. -/
def registrierung (a : Antrag) : Ausgang :=
  if !a.identitaetFestgestellt then .identitaetNichtFestgestellt
  else if !mindestalter a then .zuJung
  else if a.staatsbuerger then
    (if a.imRahmenReisedokument && !a.widerspruch then .vonAmtsWegen else .aufVerlangen)
  else if !a.inlandsbezug then .keinInlandsbezug
  else if a.schutzverfahrenOffen then .schutzverfahrenOffen
  else .aufVerlangen

/-- Ohne eindeutig festgestellte Identität kommt keine Registrierung zustande (ausgewiesen: entfaltet nur die Definition). -/
theorem ohne_identitaet_nie (a : Antrag) (h : a.identitaetFestgestellt = false) :
    registrierung a = .identitaetNichtFestgestellt := by
  simp [registrierung, h]

/-- Fremde werden nie von Amts wegen registriert (ausgewiesen: entfaltet nur die Definition). -/
theorem fremde_nur_auf_verlangen (a : Antrag) (h : a.staatsbuerger = false) : registrierung a ≠ .vonAmtsWegen := by
  unfold registrierung
  by_cases h1 : a.identitaetFestgestellt = true <;> by_cases h2 : mindestalter a = true <;>
    by_cases h3 : a.inlandsbezug = true <;> by_cases h4 : a.schutzverfahrenOffen = true <;> simp [h, h1, h2, h3, h4]

/-- Ein Widerspruch verhindert nur die amtswegige Registrierung: Der Staatsbürger kann sie dennoch verlangen (ausgewiesen: entfaltet nur die Definition). -/
theorem widerspruch_nur_amtswegig (a : Antrag) (hs : a.staatsbuerger = true) (hi : a.identitaetFestgestellt = true)
    (hm : mindestalter a = true) (hw : a.widerspruch = true) : registrierung a = .aufVerlangen := by
  simp [registrierung, hs, hi, hm, hw]

/-- Beispiel: Sophie (Staatsbürgerin, geboren am 3. März 2013) beantragt am 3. März 2027 einen Personalausweis; sie hat am 3. März 2027 das 14. Lebensjahr nach der Lesart des Beginns des Geburtstags vollendet. -/
theorem staatsbuerger_ab_14_amtswegig :
    registrierung ⟨true, ⟨2013, 3, 3⟩, ⟨2027, 3, 3⟩, true, false, true, false, false⟩ = .vonAmtsWegen := by
  decide

/-- Dieselbe Person einen Tag vor dem 14. Geburtstag: zu jung (für die amtswegige Registrierung nach dem Wortlaut; auch das Verlangen verneint das Modell, Lesart). -/
theorem staatsbuerger_unter_14_nein :
    registrierung ⟨true, ⟨2013, 3, 3⟩, ⟨2027, 3, 2⟩, true, false, true, false, false⟩ = .zuJung := by
  decide

/-- Fremder mit offenem Schutzverfahren: zunächst nicht zulässig (Abs 2 Satz 5). -/
theorem fremde_schutzverfahren_offen :
    registrierung ⟨false, ⟨1990, 6, 15⟩, ⟨2027, 3, 3⟩, false, false, true, true, true⟩ = .schutzverfahrenOffen := by
  decide

/-! ## Gültigkeit des Zertifikats bei Fremden (§ 4a Abs 2 letzter Teil) -/

/-- Höchstens drei Jahre ab der Registrierung, nur für Fremde ohne Hauptwohnsitz im Bundesgebiet; sonst gibt das Gesetz keine Höchstdauer (`none`).
    Das Ende ist der Tag, der drei Jahre nach dem Tag der Registrierung liegt (Lesart nach § 902 Abs 2 ABGB, nicht angeordnet). -/
def zertifikatBis (staatsbuerger hauptwohnsitzImBundesgebiet : Bool) (registriert : Datum) : Option Datum :=
  if !staatsbuerger && !hauptwohnsitzImBundesgebiet then some (Datum.plusJahre registriert 3) else none

/-- Beispiel: Registrierung eines Fremden ohne Hauptwohnsitz am 15. Jänner 2027: Zertifikat bis 15. Jänner 2030. -/
theorem zertifikat_fremde_3_jahre :
    zertifikatBis false false ⟨2027, 1, 15⟩ = some ⟨2030, 1, 15⟩ := by
  decide +kernel

/-- Für Staatsbürger gibt es keine Höchstdauer in § 4a (ausgewiesen). -/
theorem zertifikat_staatsbuerger_keine_hoechstdauer (h : Bool) (d : Datum) : zertifikatBis true h d = none := rfl

/-! ## Speicherdauer des vereinfachten Nachweises (§ 4 Abs 6) -/

/-- Vorname, Familienname und Geburtsdatum dürfen für längstens zwölf Monate gespeichert werden (Abs 6 Satz 3). Letzter zulässiger Tag nach Lesart des § 902 Abs 2 ABGB (nicht angeordnet). -/
def speicherungBis (gespeichertAm : Datum) : Datum := Datum.plusMonate gespeichertAm 12

/-- Beispiel: Gespeichert am 29. Februar 2028, zulässig bis 28. Februar 2029 (der 29. Februar fehlt im Zielmonat). -/
theorem speicherung_schalttag :
    speicherungBis ⟨2028, 2, 29⟩ = ⟨2029, 2, 28⟩ := by
  decide +kernel

end AustrianLawLean.EGovG.Identifikation
