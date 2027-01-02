import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Elektrizitaet.Erloeschen

/-!
# Kärntner Elektrizitätswirtschafts- und -organisationsgesetz 2011: Genehmigung, vereinfachtes Verfahren und Erlöschen (§§ 6, 9, 15)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Elektrizitätswirtschafts- und -organisationsgesetz 2011 (K-ElWOG 2011),
Gesetzesnummer 20000239, Gesamtfassung am 2. Jänner 2027. Änderung: LGBl. Nr. 96/2026 (Kundmachung 23. Dezember 2026, Artikel V,
in Kraft 1. Jänner 2027): § 1 Abs 2 neu (das EABG bestimmt, ob das Gesetz für erneuerbare Anlagen gilt), §§ 9a bis 9c entfallen, § 73
Abs 2 lit m. Das RIS-Textfeld vom 2. Jänner 2027 zeigt die Änderung noch nicht; die Funktionen dieses Moduls berühren §§ 9a bis 9c nicht. Dokumentnummern: § 6 `LKT40019724` (in Kraft seit 15. August 2024),
§ 9 `LKT40019726` (seit 15. August 2024), § 15 `LKT40006978` (seit 1. März 2012; eine frühere Fassung führt das RIS nicht).
Der Tag 15. August 2024 steht in der Inkrafttretensbestimmung des Änderungsgesetzes, die im Text nach § 75 steht (‚Inkrafttreten 15. August 2024‘, keine wörtliche Norm; der Wortlaut dort ist nicht in der Zitatprüfung). Für Tage davor ist die Fassung nicht gelesen; die Funktionen geben dort `offen`.

Zitate (Wortlaut der Gesamtfassung):
* **§ 6 Abs 1:** „Die Errichtung und der Betrieb einer Erzeugungsanlage mit einer elektrischen Engpassleistung von mehr als 500 kW
  bedürfen, unbeschadet der nach anderen Rechtsvorschriften erforderlichen Bewilligungen, einer elektrizitätswirtschaftsrechtlichen
  Genehmigung.“
* **§ 9 Abs 1:** „Erzeugungsanlagen, die nicht schon gemäß § 6 von der Bewilligungspflicht ausgenommen sind, a) die ausschließlich zur
  ortsfesten Notstromversorgung bestimmt sind oder b) deren elektrische Engpassleistung höchstens 1000 kW beträgt, sind
  elektrizitätswirtschaftsrechtlich in einem vereinfachten Verfahren zu genehmigen.“
* **§ 15 Abs 1:** „Die elektrizitätswirtschaftsrechtliche Genehmigung erlischt, wenn a) mit der Errichtung der Erzeugungsanlage nicht
  innerhalb von drei Jahren ab der Rechtskraft des Genehmigungsbescheides begonnen wird; b) die Voraussetzungen für den Betrieb der
  Erzeugungsanlage nach Ablauf von fünf Jahren ab der Rechtskraft des Genehmigungsbescheides noch nicht vorliegen; c) der Betrieb nicht
  innerhalb eines Jahres nach Vorliegen der Voraussetzungen für die Inbetriebnahme aufgenommen wird; d) der Inhaber der Genehmigung nach
  § 14 Abs. 2 anzeigt, dass die Erzeugungsanlage stillgelegt wird, oder e) der Betrieb der Erzeugungsanlage ohne sachlich gerechtfertigten
  Grund durch mehr als fünf Jahre unterbrochen wird.“
* **§ 15 Abs 2:** „Die Behörde darf die Fristen nach Abs. 1 lit. a bis lit. c und lit. e erstrecken, wenn der Inhaber der
  elektrizitätswirtschaftsrechtlichen Genehmigung glaubhaft nachweist, dass die Fristerstreckung wegen der erforderlichen Planungs- oder
  Bauarbeiten oder aus betriebstechnischen Gründen erforderlich ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Lesarten und Annahmen:**
* Die Leistung in § 6 und § 9 ist die Engpassleistung in ganzen kW. Der Text sagt nicht, ob eine Anlage mit 500,4 kW
  „mehr als 500 kW“ hat; das Modell nimmt ganze kW.
* § 6 Abs 2 (Ausnahmen lit a bis f: u. a. abfall-, gewerberechtliche Anlagen (lit a), mobile Notstromanlagen (lit b),
  Photovoltaik auf bestehenden baulichen Anlagen (lit c), Wasserkraft ohne unzumutbare Belästigung (lit f)) ist nicht modelliert;
  die Antwort darauf ist die Eingabe `ausnahme`. Andere Bewilligungen bleiben nach Abs 1 daneben erforderlich und sind hier nicht geprüft.
* Ab dem 1. Jänner 2027 gibt das Modell für erneuerbare Anlagen (`erneuerbar` nicht `nein`) `offen` aus: ob das K-ElWOG für sie gilt,
  bestimmt nach § 1 Abs 2 das EABG, dessen Wortlaut hier nicht gelesen ist.
* § 9 setzt voraus, dass die Anlage nach § 6 genehmigungspflichtig ist („nicht schon gemäß § 6 von der Bewilligungspflicht ausgenommen“). Das Modell verknüpft
  beides mit `und`.
* Die Fristen des § 15 Abs 1 zählen ab der Rechtskraft, die Frist der lit c ab dem Vorliegen der Voraussetzungen für die
  Inbetriebnahme; die Zählweise steht in `Elektrizitaet.Erloeschen`.

## Geltungsbeginn

Vor dem 15. August 2024 geben `genehmigungspflicht`, `vereinfacht` und `vereinfachtesVerfahren` `offen` aus; die Fassung
davor ist nicht gelesen. Die Fristen des § 15 gelten seit dem 1. März 2012 (K-ElWOG 2011); für Tage davor geben die Funktionen `offen` aus. Liegt
schon der Beginn der Frist (etwa die Rechtskraft) vor dem 1. März 2012, stehen Erlöschen und Fortbestand nicht fest (`offen`): Das Gesetz von 2006 ist
nicht gelesen, und § 74 enthält für ältere Genehmigungen keine eigene Regel.

## Befunde

* **Die Schwelle hat zwei Seiten (`genehmigungspflichtLeistung`).** Bei höchstens 500 kW steht fest, dass die Anlage nicht
  genehmigungspflichtig ist (`nein`), auch wenn die Ausnahmen offen sind. Bei mehr als 500 kW entscheidet allein die Ausnahme.
* **Das vereinfachte Verfahren ist breiter als die Schwelle von 500 kW:** Anlagen mit bis zu 1000 kW bekommen es, ohne dass
  die Notstromfrage geklärt wäre (`vereinfacht`). Das ist im Wortlaut so angelegt („oder“).
* **Eine Frist lässt die Genehmigung erst nach ihrem Ende erlöschen.** Vor dem rechnerischen Ende der jeweiligen Frist führt diese
  Regel zu `nein`, auch bei noch nicht begonnenem Bau; eine andere Regel (etwa die Anzeige der Stilllegung nach lit d) kann früher
  greifen. Wer erst am verschobenen Werktag beginnt, gibt `offen` ein.

## Nicht modelliert

* § 6 Abs 2 lit a bis f (Ausnahmen, darunter die Photovoltaik auf bestehenden baulichen Anlagen nach lit c): Eingabe, nicht geprüft.
  Die Ausnahme lit c ist für die Praxis der wichtigste Fall und braucht eine eigene Eingabe, bevor das Ergebnis verlässlich ist.
* § 6 Abs 3 (Wesentlichkeit der Änderung), § 7 (Antrag), §§ 8, 10, 11 (Verfahren und Voraussetzungen: Nachbarn, Gefährdung),
  § 9a bis 9c (Anlaufstelle und Beschleunigung für erneuerbare Energie, Fristen von 30 und 45 Tagen; Fassung seit 21. Februar 2026),
  die mit 1. Jänner 2027 entfallen (LGBl. Nr. 96/2026, Artikel V Z 2).
* § 15 Abs 3 (Feststellung des Erlöschens, Beseitigung), § 15 Abs 2 (Erstreckung: nur als Eingaben `verlaengertA` bis `verlaengertE`, je Frist).
* Die Kärntner Photovoltaikanlagen-Verordnung 2024 (K-PhV 2024, Gesetzesnummer 20000941) steht mit eigenen Bestimmungen neben dem
  Gesetz und ist nicht gelesen.

## Rechtsprechung

* LVwG Kärnten 14. 10. 2022, KLVwG-771/8/2022 (ECLI:AT:LVWGKA:2022:KLVwG.771.8.2022.), zu einer früheren Fassung von § 6 Abs 2
  lit a: Eine Photovoltaikanlage, deren Hauptzweck die Stromversorgung einer gewerblichen Betriebsanlage ist, wird im
  gewerberechtlichen Verfahren behandelt und braucht keine Genehmigung nach dem K-ElWOG; eine davon unabhängige Anlage braucht sie.
  Diese Frage steckt in der Eingabe `ausnahme`; das Modell entscheidet sie nicht.
-/

-- Modultabelle: §§ 6, 9, 15 K-ElWOG 2011 (Genehmigungspflicht über 500 kW, vereinfachtes Verfahren bis 1000 kW, Erlöschen) | `krnt_genehmigungspflicht_schwelle`, `krnt_vereinfacht_schwelle`, `krnt_erloeschen_litb`

namespace AustrianLawLean.KrntElWOG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Elektrizitaet.Erloeschen

/-- Beginn der Fassung von § 6 und § 9 (Änderungsgesetz, in Kraft 15. August 2024). -/
def fassungAb : Datum := ⟨2024, 8, 15⟩

/-- § 6 Abs 1: Genehmigungspflicht bei mehr als 500 kW. `ausnahme` ist die Antwort auf § 6 Abs 2 und anderes Recht. Bis 500 kW
    steht fest, dass keine Genehmigungspflicht besteht. -/
def genehmigungspflichtLeistung (kw : Nat) (ausnahme : Wertung) : Wertung :=
  if kw ≤ 500 then nein else nicht ausnahme

/-- Ab dem 1. Jänner 2027 bestimmt das Erneuerbaren-Ausbau-Beschleunigungsgesetz, ob und inwieweit das Landesgesetz für erneuerbare
    Anlagen gilt (§ 1 Abs 2 K-ElWOG in der Fassung LGBl. Nr. 96/2026). `erneuerbar` = ja/offen: das Modell sagt dort `offen`. -/
def eabgAb : Datum := ⟨2027, 1, 1⟩

/-- `genehmigungspflichtLeistung` für das Datum `stichtag`; vor dem 15. August 2024 `offen`; ab dem 1. Jänner 2027 bei erneuerbaren
    Anlagen (`erneuerbar` nicht `nein`) `offen`, außer die Anlage ist schon nach dem Landesgesetz frei: die Genehmigungsfreistellungen
    bleiben nach § 1 Abs 2 zweiter Satz unberührt. -/
def genehmigungspflicht (stichtag : Datum) (kw : Nat) (erneuerbar ausnahme : Wertung) : Wertung :=
  if Datum.le fassungAb stichtag then
    (if Datum.le eabgAb stichtag then
      (match erneuerbar with
       | nein => genehmigungspflichtLeistung kw ausnahme
       | _ => if genehmigungspflichtLeistung kw ausnahme = nein then nein else offen)
     else genehmigungspflichtLeistung kw ausnahme)
  else offen

/-- § 9 Abs 1 lit a und b: vereinfachtes Verfahren, wenn die Anlage ausschließlich zur ortsfesten Notstromversorgung bestimmt ist
    (`notstrom`) oder höchstens 1000 kW hat. Bis 1000 kW steht es fest. -/
def vereinfachtLeistung (kw : Nat) (notstrom : Wertung) : Wertung :=
  if kw ≤ 1000 then ja else notstrom

/-- `vereinfachtLeistung` für das Datum `stichtag`; vor dem 15. August 2024 `offen`; ab 1. Jänner 2027 bei erneuerbaren Anlagen `offen`. -/
def vereinfacht (stichtag : Datum) (kw : Nat) (erneuerbar notstrom : Wertung) : Wertung :=
  if Datum.le fassungAb stichtag then
    (if Datum.le eabgAb stichtag then
      (match erneuerbar with
       | nein => vereinfachtLeistung kw notstrom
       | _ => offen)
     else vereinfachtLeistung kw notstrom)
  else offen

/-- § 9 insgesamt: die Anlage ist nach § 6 genehmigungspflichtig (`und`) und fällt unter lit a oder b. -/
def vereinfachtesVerfahren (stichtag : Datum) (kw : Nat) (erneuerbar ausnahme notstrom : Wertung) : Wertung :=
  und (genehmigungspflicht stichtag kw erneuerbar ausnahme) (vereinfacht stichtag kw erneuerbar notstrom)

/-- Beginn der Fassung von § 15 (K-ElWOG 2011 in Kraft 1. März 2012); davor galt das Gesetz von 2006, nicht gelesen: `offen`. -/
def fassungAb15 : Datum := ⟨2012, 3, 1⟩

/-- § 15 Abs 1 lit a: Beginn der Errichtung binnen drei Jahren ab Rechtskraft (`begonnen` = bis zum Fristende begonnen). -/
def erloeschenLitA (rechtskraft stichtag : Datum) (begonnen verlaengert : Wertung) : Wertung :=
  if Datum.le fassungAb15 stichtag then
    nurAb fassungAb15 rechtskraft (erloschenNachFrist rechtskraft 3 stichtag begonnen verlaengert)
  else offen

/-- § 15 Abs 1 lit b: Voraussetzungen für den Betrieb binnen fünf Jahren ab Rechtskraft. -/
def erloeschenLitB (rechtskraft stichtag : Datum) (voraussetzungen verlaengert : Wertung) : Wertung :=
  if Datum.le fassungAb15 stichtag then
    nurAb fassungAb15 rechtskraft (erloschenNachFrist rechtskraft 5 stichtag voraussetzungen verlaengert)
  else offen

/-- § 15 Abs 1 lit c: Betriebsaufnahme binnen eines Jahres ab dem Vorliegen der Voraussetzungen für die Inbetriebnahme
    (`vorliegend` ist dieses Datum). -/
def erloeschenLitC (vorliegend stichtag : Datum) (aufgenommen verlaengert : Wertung) : Wertung :=
  if Datum.le fassungAb15 stichtag then
    nurAb fassungAb15 vorliegend (erloschenNachFrist vorliegend 1 stichtag aufgenommen verlaengert)
  else offen

/-- § 15 Abs 1 lit d: Anzeige der Stilllegung durch den Inhaber (`ja`: erloschen). -/
def erloeschenLitD (angezeigt : Wertung) : Wertung := angezeigt

/-- § 15 Abs 1 lit e: Unterbrechung des Betriebs durch mehr als fünf Jahre ohne sachlich gerechtfertigten Grund. `erledigt` heißt:
    der Betrieb ist bis zum Fristende wieder aufgenommen oder die Unterbrechung ist sachlich gerechtfertigt. -/
def erloeschenLitE (unterbrochenSeit stichtag : Datum) (erledigt verlaengert : Wertung) : Wertung :=
  if Datum.le fassungAb15 stichtag then
    nurAb fassungAb15 unterbrochenSeit (erloschenNachFrist unterbrochenSeit 5 stichtag erledigt verlaengert)
  else offen

/-- § 15 Abs 1 insgesamt: erloschen, wenn eine der Regeln lit a bis lit e erfüllt ist. Jede Frist hat ihre eigene Erstreckung
    (§ 15 Abs 2 gilt für lit a, b, c und e getrennt: `verlaengertA` bis `verlaengertE`).
    `vorliegend` und `unterbrochenSeit` sind `none`, wenn die Voraussetzungen nie vorlagen oder der Betrieb nie unterbrochen war. -/
def erloschen (rechtskraft : Datum) (vorliegend unterbrochenSeit : Option Datum) (stichtag : Datum)
    (begonnen voraussetzungen aufgenommen unterbrechungErledigt angezeigt : Wertung)
    (verlaengertA verlaengertB verlaengertC verlaengertE : Wertung) : Wertung :=
  if Datum.le fassungAb15 stichtag then
    oder (oder (oder (oder (erloeschenLitA rechtskraft stichtag begonnen verlaengertA)
                            (erloeschenLitB rechtskraft stichtag voraussetzungen verlaengertB))
                       (seitEreignis vorliegend (fun d => erloeschenLitC d stichtag aufgenommen verlaengertC)))
                  (seitEreignis unterbrochenSeit (fun d => erloeschenLitE d stichtag unterbrechungErledigt verlaengertE)))
          (erloeschenLitD angezeigt)
  else offen

/-! ## Beispiele -/

/-- Leistung an der Schwelle: 500 kW ist nicht genehmigungspflichtig, 501 kW schon (ohne Ausnahme). -/
example : genehmigungspflichtLeistung 500 offen = nein := by decide
example : genehmigungspflichtLeistung 501 nein = ja := by decide

/-- Eine bewilligte Ausnahme nimmt eine Anlage über 500 kW heraus; eine offene Ausnahme lässt es offen. -/
example : genehmigungspflichtLeistung 800 ja = nein := by decide
example : genehmigungspflichtLeistung 800 offen = offen := by decide

/-- Vor dem 15. August 2024 gibt es kein Ergebnis, auch bei 10 000 kW. -/
example : genehmigungspflicht ⟨2024, 8, 14⟩ 10000 nein nein = offen := by decide
example : genehmigungspflicht ⟨2024, 8, 15⟩ 10000 nein nein = ja := by decide

/-- Ab dem 1. Jänner 2027: eine erneuerbare Anlage ist offen (EABG), eine andere wie bisher. -/
example : genehmigungspflicht ⟨2027, 1, 1⟩ 10000 ja nein = offen := by decide
example : genehmigungspflicht ⟨2027, 1, 1⟩ 10000 nein nein = ja := by decide

/-- Die Freistellung bleibt auch ab 2027: 400 kW oder eine Ausnahme nach § 6 Abs 2. -/
example : genehmigungspflicht ⟨2027, 1, 1⟩ 800 ja ja = nein := by decide
example : genehmigungspflicht ⟨2027, 1, 1⟩ 400 ja nein = nein := by decide

/-- Vereinfachtes Verfahren: 1000 kW ja, 1001 kW nur mit Notstrom. -/
example : vereinfachtLeistung 1000 nein = ja := by decide
example : vereinfachtLeistung 1001 nein = nein := by decide
example : vereinfachtLeistung 1001 ja = ja := by decide

/-- Eine Anlage von 400 kW ist nach § 6 genehmigungspflichtig? Nein: 400 kW liegen unter der Schwelle, also ist § 9 nicht einschlägig. -/
example : vereinfachtesVerfahren ⟨2026, 1, 2⟩ 400 nein nein nein = nein := by decide

/-- Erlöschen nach § 15 lit a: Rechtskraft am Mittwoch 10. Jänner 2024; das Fristende 10. Jänner 2027 ist ein Sonntag, verschoben
    wird auf Montag 11. Jänner 2027. Zwischen 10. und 11. Jänner ist es `offen`, danach `ja`, wenn nichts begonnen ist. -/
example : erloeschenLitA ⟨2024, 1, 10⟩ ⟨2027, 1, 10⟩ nein nein = nein := by decide
example : erloeschenLitA ⟨2024, 1, 10⟩ ⟨2027, 1, 11⟩ nein nein = offen := by decide
example : erloeschenLitA ⟨2024, 1, 10⟩ ⟨2027, 1, 12⟩ nein nein = ja := by decide
example : erloeschenLitA ⟨2024, 1, 10⟩ ⟨2027, 1, 12⟩ ja nein = nein := by decide

/-- Erlöschen nach § 15 lit c: Voraussetzungen am 1. März 2026 vorliegend; Betrieb bis 2. März 2027 nicht aufgenommen: ja. -/
example : erloeschenLitC ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ nein nein = nein := by decide
example : erloeschenLitC ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ nein nein = ja := by decide

/-- Ganzes Erlöschen: ist alles erledigt, erlischt nichts; ist nur die Unterbrechung (lit e) nicht erledigt, erlischt die Genehmigung. -/
example : erloschen ⟨2020, 5, 20⟩ (some ⟨2020, 5, 20⟩) (some ⟨2020, 5, 20⟩) ⟨2025, 5, 21⟩
    ja ja ja ja nein nein nein nein nein = nein := by decide
example : erloschen ⟨2020, 5, 20⟩ (some ⟨2020, 5, 20⟩) (some ⟨2020, 5, 20⟩) ⟨2025, 5, 21⟩
    ja ja ja nein nein nein nein nein nein = ja := by decide
/-- Die Anzeige der Stilllegung (lit d) allein genügt. -/
example : erloschen ⟨2020, 5, 20⟩ (some ⟨2020, 5, 20⟩) (some ⟨2020, 5, 20⟩) ⟨2020, 5, 21⟩
    ja ja ja ja ja nein nein nein nein = ja := by decide
/-- Eine bewilligte Erstreckung nur für den Baubeginn (lit a) ändert lit e nicht: lit e erlischt. -/
example : erloschen ⟨2020, 5, 20⟩ (some ⟨2020, 5, 20⟩) (some ⟨2020, 5, 20⟩) ⟨2025, 5, 21⟩
    nein ja ja ja nein nein ja nein nein = ja := by decide
/-- Nie fertig geworden und nie unterbrochen: Nach fünf Jahren erlischt die Genehmigung nach lit b, lit c und e sind nicht berührt. -/
example : erloschen ⟨2020, 5, 20⟩ none none ⟨2025, 5, 21⟩
    ja nein nein nein nein nein nein nein nein = ja := by decide
example : erloschen ⟨2020, 5, 20⟩ none none ⟨2025, 5, 21⟩
    ja ja nein nein nein nein nein nein nein = nein := by decide
/-- Vor dem 1. März 2012 gilt der Text nicht: `offen`. -/
example : erloschen ⟨2010, 5, 20⟩ (some ⟨2010, 5, 20⟩) (some ⟨2010, 5, 20⟩) ⟨2011, 12, 31⟩
    nein nein nein nein nein nein nein nein nein = offen := by decide

/-- Rechtskraft vor dem 1. März 2012: ein Erlöschen steht nicht fest. -/
example : erloeschenLitA ⟨2012, 2, 29⟩ ⟨2016, 1, 4⟩ nein nein = offen ∧
    erloeschenLitA ⟨2012, 2, 29⟩ ⟨2016, 1, 4⟩ ja nein = offen ∧
    erloeschenLitA ⟨2012, 3, 1⟩ ⟨2016, 1, 4⟩ nein nein = ja := by decide +kernel

/-- Ohne Ausnahme ist eine Anlage genau dann nach der Leistung genehmigungspflichtig, wenn sie mehr als 500 kW hat. -/
theorem krnt_genehmigungspflicht_schwelle (kw : Nat) : genehmigungspflichtLeistung kw nein = ja ↔ 500 < kw := by
  unfold genehmigungspflichtLeistung
  split <;> simp [nicht] <;> omega

/-- Ohne Notstromzweck gilt das vereinfachte Verfahren nach der Leistung genau bis 1000 kW. -/
theorem krnt_vereinfacht_schwelle (kw : Nat) : vereinfachtLeistung kw nein = ja ↔ kw ≤ 1000 := by
  unfold vereinfachtLeistung
  split <;> simp [*]

/-- Bis zum rechnerischen Ende der Fünfjahresfrist der lit b erlischt nach dieser Regel nichts. -/
theorem krnt_erloeschen_litb (rechtskraft stichtag : Datum) (verlaengert : Wertung)
    (h : Datum.le stichtag (rechtskraft.plusJahre 5) = true) :
    erloeschenLitB rechtskraft stichtag nein verlaengert ≠ ja := by
  unfold erloeschenLitB nurAb
  rw [erloschen_nicht_vor_fristende _ _ _ _ _ h]
  split <;> (try split) <;> simp

end AustrianLawLean.KrntElWOG
