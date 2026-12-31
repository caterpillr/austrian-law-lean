import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GSVG.PvUeberweisung

/-!
# GSVG: Übergangsbestimmungen zum Leistungsrecht (§§ 238 bis 245 und 247)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 238 (`NOR12098747`),
§ 239 (`NOR12116075`), § 240 (`NOR12098749`), § 240a (`NOR12098750`), § 241 (`NOR12098751`), § 242 (`NOR12098752`),
§ 243 (`NOR12098753`), § 244 (`NOR12098754`), § 245 (`NOR12098755`), § 247 (`NOR12098758`). BGBl. I Nr. 147/2026 ändert
diese Paragraphen nicht.

Ergänzend gelesen: GSVG §§ 131, 136 und 145 in der geltenden Fassung (für die Verweise, die ins Leere laufen).

Gerechnet ist, was noch für Ansprüche und Zeiten aus der Zeit vor 1979 wirken kann: welches Recht für damals bestehende Pensionen
gilt, der Schutz höherer alter Leistungen, die Fristen für nachträgliche Anträge, die Erstattung beim Wechsel ins
pensionsfreie Dienstverhältnis vor 1972, die Ersatzzeiten aus 1938 bis 1945.

Personenkreis: Pensionsbezieher mit Anspruch oder Stichtag vor dem 1. Jänner 1979, Hinterbliebene, Versicherte mit Zeiten
davor.

Zitate:
* **§ 238 Abs 3 GSVG:** „und zwar solange, als sie die Leistung übersteigt, die nach den Bestimmungen dieses Bundesgesetzes gebührt.“
* **§ 238 Abs 4 GSVG:** „wenn der Antrag bis 31. Dezember 1979 gestellt wird, sonst ab dem der Antragstellung folgenden
  Monatsersten.“
* **§ 240 Abs 1 GSVG:** „nur für Leistungen, bei denen der Stichtag nach dem 31. Dezember 1978 liegt.“
* **§ 247 GSVG:** „wenn der Versicherte unmittelbar vor dem 13. März 1938 seinen Wohnsitz im Gebiet der Republik Österreich
  gehabt hat“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Justiz): `GSVG §238` bis `§245` und `§247` je 0 Treffer. VwGH, VfGH und BVwG nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 238 Abs 5 nennt § 131 Abs 1 lit c, § 240 Abs 1 und § 240a Abs 1 nennen § 145 Abs 1 lit b und c; die geltenden §§ 131 und 145
  haben keine solchen Buchstaben. Nicht gerechnet.
* § 238 Abs 6 nimmt Ehen nach Scheidungen aus § 136 Abs 2 aus; § 136 Abs 2 ist heute die Befristung der Witwenpension. Ob das
  heute noch einen Fall trifft, sagt der Text nicht.
* § 247 sagt ‚zwischen dem 12. März 1938 und dem 10. April 1945‘; das Modell zählt beide Tage mit.

## Befunde

* **Eine höhere alte Leistung bleibt, solange sie höher ist (`gsvg_altleistung_bleibt`).**
* **Ein später Antrag wirkt erst ab dem folgenden Monatsersten (`gsvg_antrag_ab_monatserstem`).**

## Annahmen und Lesarten

* ‚Sonst ab dem auf die Antragstellung folgenden Monatsersten‘: Ein Antrag am Monatsersten wirkt erst ab dem nächsten.
* Stichtag der Neubemessung nach § 240 Abs 2: der Antragstag, wenn er ein Monatserster ist, sonst der folgende Monatserste.
* ‚Dasselbe gilt auch‘ in § 241 nimmt das Fenster des Stichtags aus, die übrigen Voraussetzungen bleiben.

## Mutation

Geprüft am 31. Dezember 2026 mit tools/mutiere.py (`-j 1`). 140 gültige Mutanten, 138 getötet. Die beiden Überlebenden ändern in `folgenderMonatserster` den Hilfstag,
der danach durch den Monatsersten ersetzt wird; sie sind gleichwertig.

## Nicht modelliert

@nicht-modelliert p238/abs5: ersetzt § 131 Abs 1 lit c, den es in der geltenden Fassung nicht gibt; keine Wirkung gerechnet
@nicht-modelliert p238/abs6/satz1: Ausnahme von § 136 Abs 2 für Ehen nach einer Scheidung; wirkt nur bei Ehen aus 1978 bis 1981, die heute mindestens 45 Jahre dauern
@nicht-modelliert p238/abs6/lita: Voraussetzung der Ausnahme (Scheidung nach § 55 EheG), siehe Satz 1
@nicht-modelliert p238/abs6/litb: Voraussetzung der Ausnahme (Eheschließung 1978 bis 1981, Altersunterschied bis 25 Jahre), siehe Satz 1
@nicht-modelliert p239/abs1/satz3: Ausschlussgründe für den Einkauf; Anträge waren nur bis 1980 möglich
@nicht-modelliert p239/abs1/z1: Ausschlussgrund Pensionsbezug im Zeitpunkt des Antrags, erledigt
@nicht-modelliert p239/abs1/z2: Ausschlussgrund öffentliches Dienstverhältnis im Zeitpunkt des Antrags, erledigt
@nicht-modelliert p239/abs1/z3: Ausschlussgrund internationale Organisation im Zeitpunkt des Antrags, erledigt
@nicht-modelliert p239/abs2: nur ganze Monate ohne andere Versicherungszeiten einkaufbar; Einkauf abgeschlossen
@nicht-modelliert p239/abs4: Fortsetzung des Verfahrens nach dem Tod; Verfahren aus Anträgen bis 1980
@nicht-modelliert p239/abs5: Monatsbeträge in Schilling für damalige Einkäufe
@nicht-modelliert p239/abs6/satz1: Zahlung binnen sechs Monaten ab Bewilligung, abgelaufen
@nicht-modelliert p239/abs6/satz2: Teilzahlungen bis 60 Monatsraten, abgelaufen
@nicht-modelliert p239/abs6/satz3: Fälligkeit der Raten am 20., abgelaufen
@nicht-modelliert p239/abs7/satz2: Neufeststellung beim damaligen Zahlungseingang, erledigt
@nicht-modelliert p239/abs8/satz1: jährliche Erhöhung später gezahlter Beiträge, erledigt
@nicht-modelliert p239/abs8/lita: Ausnahme bei Zahlung binnen drei Monaten, erledigt
@nicht-modelliert p239/abs8/litb/satz1: Ausnahme nach Herabsetzungsantrag, erledigt
@nicht-modelliert p239/abs8/litb/satz2: maßgebende Höhe zum Antragszeitpunkt, erledigt
@nicht-modelliert p239/abs9/satz1: Herabsetzung in Härtefällen durch das Ministerium, erledigt
@nicht-modelliert p239/abs9/satz2: Beispiel des Härtefalls, erledigt
@nicht-modelliert p239/abs10/satz1: Erlöschen der Bewilligung bei Ratenverzug, erledigt
@nicht-modelliert p239/abs10/satz2: Rückerstattung der Raten, erledigt
@nicht-modelliert p239/abs11: Anfall frühestens 24 Monate nach dem Antrag bis 1980, abgelaufen
@nicht-modelliert p239/abs12/satz1: Nachzahlung nach Eintritt des Versicherungsfalls während des Einkaufs, erledigt
@nicht-modelliert p239/abs12/satz2: zunächst Feststellung ohne die eingekauften Zeiten, erledigt
@nicht-modelliert p239/abs12/satz3: Neufeststellung nach Zahlung, erledigt
@nicht-modelliert p239/abs12/satz4: Rückerstattung bei unterlassener Zahlung, erledigt
@nicht-modelliert p239/abs13/satz1: Einleitung der Regel zur Bemessungsgrundlage der eingekauften Zeiten (§§ 127 Abs 1, 127c)
@nicht-modelliert p239/abs13/z1: Bemessungsbetrag für Stichtage 1978, nur für damals zuerkannte Pensionen
@nicht-modelliert p239/abs13/z2: Bemessungsbetrag für spätere Stichtage in Schilling; die eingekauften Monate wirken nach dem damaligen Bemessungsrecht
@nicht-modelliert p239/abs13/s1/satz1: Aufwertung mit dem Faktor für 1979, Teil derselben Bemessung
@nicht-modelliert p239/abs13/s1/satz2: verhältnismäßiger Betrag bei Herabsetzung, Teil derselben Bemessung
@nicht-modelliert p240/abs1/satz3: Zuständigkeit und Bemessung bei mehreren Eigenpensionen vor Anwendung des § 145 Abs 1 lit b oder c, die es nicht gibt
@nicht-modelliert p240/abs2/satz3: Regeln der Neubemessung (Zuständigkeit, Bemessungsgrundlagen, Deckung der Monate) für Pensionen vor 1979
@nicht-modelliert p240/abs3: Neubemessung bei Tod mit zuerkanntem Anspruch, sinngemäß Abs 1; nur für Ansprüche aus der Zeit vor 1979
@nicht-modelliert p240a/abs1: Gleichstellung freiwilliger Zeiten für § 145 Abs 1 lit c, den es in der geltenden Fassung nicht gibt; die Wirkung heute ist nicht geregelt
@nicht-modelliert p240a/abs2/satz1: rückwirkende Anwendung des Abs 1 auf Antrag für Stichtage nach 1972; wie Abs 1
@nicht-modelliert p242/t1: Befugnis, Rehabilitation in Vertragseinrichtungen zu gewähren, solange eigene fehlen; kein Anspruch
@nicht-modelliert p244/t1/satz1: Weiterführung der Verwaltungskörper 1978, erledigt
@nicht-modelliert p244/t1/satz2: Anrechnung auf die Amtsdauer, erledigt
@nicht-modelliert p245/t1/satz1: Rücklage im Geschäftsjahr 1981, erledigt
@nicht-modelliert p245/lita: Überweisung an die Pensionsversicherung 1981, erledigt
@nicht-modelliert p245/litb/satz1: Aufwendungen der Vorsorgeuntersuchungen 1981, erledigt
@nicht-modelliert p245/litb/satz2: Zuführung des Unterschiedsbetrags 1981, erledigt
@nicht-modelliert p245/s1/satz1: monatliche Bevorschussung 1981, erledigt
@nicht-modelliert p245/s1/satz2: Ausgleich 1982, erledigt

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 238 bis 245, 247 GSVG | `gsvg_altleistung_bleibt`, `gsvg_antrag_ab_monatserstem`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.UebergangPension

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Der erste Tag des Monats, der auf das Datum folgt. -/
def folgenderMonatserster (d : Datum) : Datum :=
  let n := Datum.plusMonate ⟨d.jahr, d.monat, 1⟩ 1
  ⟨n.jahr, n.monat, 1⟩

/-- Antrag nach den §§ 238 Abs 4, 240 Abs 2 oder 240a Abs 2: ab wann gebührt die Leistung oder Erhöhung? Ab 1. Jänner 1979 bei Antrag
    bis 31. Dezember 1979, sonst ab dem folgenden Monatsersten.
    @key p238/abs4/satz2
    @key p240/abs2/satz4
    @key p240a/abs2/satz2 -/
def gebuehrtAbNachAntrag (antrag : Datum) : Datum :=
  if antrag.le ⟨1979, 12, 31⟩ then ⟨1979, 1, 1⟩ else folgenderMonatserster antrag

/-! ## § 238: Anwendung des neuen Rechts auf alte Ansprüche -/

/-- Welches Recht für die alte Leistung gilt. -/
inductive Recht238 where
  | gsvg
  | bisherige
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 238 Abs 1 und 2: Welches Recht gilt für eine Leistung aus der Pensionsversicherung aus der Zeit vor 1979? Für Ansprüche am
    31. Dezember 1978 ab 1979 das GSVG; für Übergangspensionen mit Anspruch nach den bisherigen Vorschriften (auch bei deren
    Weitergeltung) die bisherigen.
    @key p238/abs1
    @key p238/abs2 -/
def recht238 (anspruchEnde1978 anspruchBeiWeitergeltung uebergangspension : Bool) : Recht238 :=
  if uebergangspension then
    (if anspruchEnde1978 || anspruchBeiWeitergeltung then .bisherige else .nichtGeregelt)
  else if anspruchEnde1978 then .gsvg else .nichtGeregelt

/-- § 238 Abs 3: Höhe der Leistung in Cent. Beruhte der Anspruch am 31. Dezember 1978 auf Übergangsbestimmungen der alten
    Selbständigen-Pensionsversicherung und war die alte Leistung höher, so wird sie weitergewährt, solange sie höher ist.
    @key p238/abs3 -/
def leistung238Cent (altAufUebergangsrecht : Bool) (altCent neuCent : Nat) : Nat :=
  if altAufUebergangsrecht && neuCent < altCent then altCent else neuCent

/-- § 238 Abs 4: Ab wann gebührt die Leistung, wenn § 128 Abs 1 auf Antrag auf einen Versicherungsfall mit Stichtag vor 1979
    angewendet wird? `none`, wenn der Stichtag nicht davor liegt.
    @key p238/abs4/satz1 -/
def antragNach128 (stichtag antrag : Datum) : Option Datum :=
  if stichtag.lt ⟨1979, 1, 1⟩ then some (gebuehrtAbNachAntrag antrag) else none

/-! ## § 239: Einkauf von Zeiten als Geschäftsführer einer GmbH -/

/-- § 239 Abs 3: Kann der Einkauf noch beantragt werden? Nach dem 31. Dezember 1980 nicht mehr; für frühere Tage sagt die Frist allein
    nicht, ob er zulässig war.
    @key p239/abs3 -/
def einkaufAntragNochMoeglich (antrag : Datum) : Wertung := if Datum.lt ⟨1980, 12, 31⟩ antrag then nein else offen

/-- § 239 Abs 1 Satz 2 und Abs 7 Satz 1: Sind die eingekauften Monate Beitragsmonate der freiwilligen Versicherung? Erst, wenn der
    letzte Beitrag beim Versicherungsträger eingelangt ist; vorher nicht.
    @key p239/abs1/satz1
    @key p239/abs1/satz2
    @key p239/abs7/satz1 -/
def eingekaufteMonateErworben (einkaufBewilligt letzterBeitragEingelangt : Bool) : Wertung :=
  if !einkaufBewilligt then offen else ofBool letzterBeitragEingelangt

/-! ## § 240: Wanderversicherung -/

/-- § 240 Abs 1 Satz 1 und 2: Ist § 129 zeitlich anzuwenden? Nur bei Stichtag nach dem 31. Dezember 1978 und nicht für
    Leistungen aus dem Versicherungsfall des Todes, wenn beim Tod ein zu einem früheren Stichtag zuerkannter (oder aus einem vor 1979
    eingeleiteten Verfahren nachträglich bis zum Tod zuerkannter) Anspruch aus eigener Pensionsversicherung besteht.
    @key p240/abs1/satz1
    @key p240/abs1/satz2 -/
def anwendbar129 (stichtag : Datum) (todesfall alterEigenanspruchVor1979 : Bool) : Bool :=
  Datum.lt ⟨1978, 12, 31⟩ stichtag && !(todesfall && alterEigenanspruchVor1979)

/-- § 240 Abs 2 Satz 1: Ist auf Antrag nach § 129 Abs 7 Z 1, 2 und 5 neu zu bemessen? Bei Leistungen, die am 1. Jänner 1979
    gebühren, mit Stichtag nach dem 30. Juni 1958 und vor dem 1. Jänner 1979, wenn frühere ASVG- oder BPVG-Zeiten nicht
    berücksichtigt wurden.
    @key p240/abs2/satz1 -/
def neubemessung240 (gebuehrtAm111979 : Bool) (stichtag : Datum) (zeitenNichtBeruecksichtigt antrag : Bool) : Wertung :=
  if gebuehrtAm111979 && Datum.lt ⟨1958, 6, 30⟩ stichtag && Datum.lt stichtag ⟨1979, 1, 1⟩ && zeitenNichtBeruecksichtigt
      && antrag then ja else offen

/-- § 240 Abs 2 Satz 2: Stichtag der Neubemessung.
    @key p240/abs2/satz2 -/
def stichtagNeubemessung240 (antrag : Datum) : Datum := if antrag.tag == 1 then antrag else folgenderMonatserster antrag

/-! ## § 241: Erstattung beim Wechsel ins pensionsfreie Dienstverhältnis vor 1972 -/

/-- § 241 Satz 1: Sind die Beiträge auf Antrag zu erstatten? Wenn der Dienstgeber die Beitragsmonate für den Ruhegenuss anrechnet, für
    sie ein besonderer Pensionsbeitrag vorgeschrieben wurde und der Stichtag (§ 172 Abs 7) nach dem 30. Juni 1958, aber vor dem
    1. Jänner 1972 liegt oder über Anträge nach § 308 ASVG alter Fassung vor dem 1. Februar 1973 rechtskräftig entschieden wurde.
    @key p241/t1/satz1 -/
def erstattung241 (stichtag : Datum) (altEntscheidungVor1973 dienstgeberRechnetAn besondererPensionsbeitrag antrag : Bool) : Wertung :=
  if dienstgeberRechnetAn && besondererPensionsbeitrag && antrag
      && ((Datum.lt ⟨1958, 6, 30⟩ stichtag && Datum.lt stichtag ⟨1972, 1, 1⟩) || altEntscheidungVor1973) then ja
  else offen

/-- § 241 Satz 2: §§ 173 bis 177 gelten entsprechend; die Fälligkeit nach § 173.
    @key p241/t1/satz2 -/
def faelligkeit241 (einlangen : Datum) (ruhestandsverfahren : Bool) : PvUeberweisung.Faelligkeit :=
  PvUeberweisung.faelligkeit173 einlangen ruhestandsverfahren

/-! ## § 243: fortgeltende Übergangsbestimmungen -/

/-- § 243: Gilt eine alte Übergangsbestimmung mit Antragsabhängigkeit über 1978 hinaus weiter? Wenn der Anspruch oder die Erhöhung
    von einem Antrag abhängt und das Antragsrecht am 31. Dezember 1978 noch nicht erloschen war; sonst sagt der Satz nichts.
    @key p243/t1 -/
def uebergangsbestimmungWeiter243 (antragsabhaengig erloschenEnde1978 : Bool) : Wertung :=
  if antragsabhaengig && !erloschenEnde1978 then ja else offen

/-! ## § 247: Ersatzzeiten aus 1938 bis 1945 -/

/-- § 247: Gilt ein Tag außerhalb Österreichs zurückgelegter Zeit nach dieser Bestimmung als Ersatzzeit? Zwischen dem 12. März 1938
    und dem 10. April 1945, im Geltungsbereich der reichsrechtlichen Sozialversicherung außerhalb Österreichs, von der Art des § 116
    Abs 7 erster Satz, mit Wohnsitz in Österreich unmittelbar vor dem 13. März 1938 und österreichischer Staatsbürgerschaft nach dem
    Staatsbürgerschafts-Überleitungsgesetz 1949. Sonst sagt die Bestimmung nichts.
    @key p247/t1 -/
def ersatzzeit247 (tag : Datum) (reichsrechtlichAusserhalbOe artNach116Abs7 wohnsitzVor13031938 staatsbuergerStUeG : Bool) :
    Wertung :=
  if Datum.le ⟨1938, 3, 12⟩ tag && Datum.le tag ⟨1945, 4, 10⟩ && reichsrechtlichAusserhalbOe && artNach116Abs7
      && wohnsitzVor13031938 && staatsbuergerStUeG then ja else offen

/-! ## Sätze -/

/-- Eine höhere alte Leistung bleibt; ist die neue höher oder gleich, gilt die neue; ohne Übergangsrecht immer die neue. -/
theorem gsvg_altleistung_bleibt (alt neu : Nat) :
    neu ≤ leistung238Cent true alt neu ∧ alt ≤ leistung238Cent true alt neu ∧ leistung238Cent false alt neu = neu := by
  unfold leistung238Cent
  by_cases h : neu < alt <;> simp [h] <;> omega

/-- Anträge bis Ende 1979 wirken ab 1979, spätere ab dem folgenden Monatsersten. -/
theorem gsvg_antrag_ab_monatserstem :
    gebuehrtAbNachAntrag ⟨1979, 12, 31⟩ = ⟨1979, 1, 1⟩ ∧ gebuehrtAbNachAntrag ⟨1980, 1, 1⟩ = ⟨1980, 2, 1⟩ ∧
    gebuehrtAbNachAntrag ⟨2027, 1, 1⟩ = ⟨2027, 2, 1⟩ ∧ gebuehrtAbNachAntrag ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ ∧
    antragNach128 ⟨1978, 12, 31⟩ ⟨2027, 3, 15⟩ = some ⟨2027, 4, 1⟩ ∧ antragNach128 ⟨1979, 1, 1⟩ ⟨2027, 3, 15⟩ = none ∧
    stichtagNeubemessung240 ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ stichtagNeubemessung240 ⟨2027, 3, 2⟩ = ⟨2027, 4, 1⟩ ∧ stichtagNeubemessung240 ⟨1979, 3, 2⟩ = ⟨1979, 4, 1⟩ := by
  decide +kernel

/-- Recht für alte Ansprüche. -/
theorem gsvg_recht_238 :
    recht238 true false false = .gsvg ∧ recht238 false false false = .nichtGeregelt ∧ recht238 false true false = .nichtGeregelt ∧
    recht238 true false true = .bisherige ∧ recht238 false true true = .bisherige ∧ recht238 false false true = .nichtGeregelt ∧
    leistung238Cent true 1000 999 = 1000 ∧ leistung238Cent true 1000 1001 = 1001 := by decide

/-- § 239 und § 240: Fristen und Stichtage beidseitig. -/
theorem gsvg_einkauf_wanderversicherung :
    einkaufAntragNochMoeglich ⟨1980, 12, 31⟩ = offen ∧ einkaufAntragNochMoeglich ⟨1981, 1, 1⟩ = nein ∧
    eingekaufteMonateErworben true true = ja ∧ eingekaufteMonateErworben true false = nein ∧
    eingekaufteMonateErworben false true = offen ∧
    anwendbar129 ⟨1979, 1, 1⟩ false false = true ∧ anwendbar129 ⟨1978, 12, 31⟩ false false = false ∧
    anwendbar129 ⟨1979, 1, 1⟩ true true = false ∧ anwendbar129 ⟨1979, 1, 1⟩ false true = true ∧
    anwendbar129 ⟨1979, 1, 1⟩ true false = true ∧
    neubemessung240 true ⟨1958, 7, 1⟩ true true = ja ∧ neubemessung240 true ⟨1958, 6, 30⟩ true true = offen ∧
    neubemessung240 true ⟨1978, 12, 31⟩ true true = ja ∧ neubemessung240 true ⟨1979, 1, 1⟩ true true = offen ∧
    neubemessung240 false ⟨1960, 1, 1⟩ true true = offen ∧ neubemessung240 true ⟨1960, 1, 1⟩ false true = offen ∧
    neubemessung240 true ⟨1960, 1, 1⟩ true false = offen := by decide +kernel

/-- § 241 bis § 247: Grenztage. -/
theorem gsvg_altzeiten_beispiele :
    erstattung241 ⟨1958, 7, 1⟩ false true true true = ja ∧ erstattung241 ⟨1958, 6, 30⟩ false true true true = offen ∧
    erstattung241 ⟨1971, 12, 31⟩ false true true true = ja ∧ erstattung241 ⟨1972, 1, 1⟩ false true true true = offen ∧
    erstattung241 ⟨1972, 1, 1⟩ true true true true = ja ∧ erstattung241 ⟨1960, 1, 1⟩ false false true true = offen ∧
    erstattung241 ⟨1960, 1, 1⟩ false true false true = offen ∧ erstattung241 ⟨1960, 1, 1⟩ false true true false = offen ∧
    faelligkeit241 ⟨1972, 3, 10⟩ false = .bis ⟨1973, 9, 10⟩ ∧ faelligkeit241 ⟨1972, 3, 10⟩ true = .unverzueglich ∧
    uebergangsbestimmungWeiter243 true false = ja ∧ uebergangsbestimmungWeiter243 true true = offen ∧
    uebergangsbestimmungWeiter243 false false = offen ∧
    ersatzzeit247 ⟨1938, 3, 12⟩ true true true true = ja ∧ ersatzzeit247 ⟨1938, 3, 11⟩ true true true true = offen ∧
    ersatzzeit247 ⟨1945, 4, 10⟩ true true true true = ja ∧ ersatzzeit247 ⟨1945, 4, 11⟩ true true true true = offen ∧
    ersatzzeit247 ⟨1940, 1, 1⟩ false true true true = offen ∧ ersatzzeit247 ⟨1940, 1, 1⟩ true false true true = offen ∧
    ersatzzeit247 ⟨1940, 1, 1⟩ true true false true = offen ∧ ersatzzeit247 ⟨1940, 1, 1⟩ true true true false = offen := by
  decide +kernel

end AustrianLawLean.GSVG.UebergangPension
