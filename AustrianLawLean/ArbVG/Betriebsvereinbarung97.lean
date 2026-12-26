import AustrianLawLean.ArbVG.Betriebsvereinbarung
import AustrianLawLean.ArbVG.Mitwirkung

/-!
# Betriebsvereinbarung: Gegenstände, Schlichtungsstelle, Betriebsübergang, Nachwirkung (§§ 31, 32, 96, 96a, 97 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 31 (`NOR40062841`),
§ 32 (`NOR12097000`), § 96 (`NOR40123095`), § 96a (`NOR12097069`), § 97 (`NOR40264545`).
Übergang (§ 272 Abs 36 und 39 ArbVG): § 97 Abs 1 Z 27 gilt in der Fassung BGBl. I Nr. 61/2021 seit 1. April 2021, in der Fassung BGBl. I Nr. 110/2024
(Telearbeit) seit 1. Jänner 2025; gerechnet ist die geltende Fassung.

Ergänzt `ArbVG.Betriebsvereinbarung` (Abschluss, Günstigkeit, Kündigung, Nachwirkung, Zustimmungsbedarf).

Zitate:
* **§ 31 Abs 7 Satz 1 ArbVG:** „Die Geltung von Betriebsvereinbarungen bleibt für Arbeitnehmer von Betrieben oder Betriebsteilen, die von einem anderen Betrieb aufgenommen werden, insoweit unberührt, als sie Angelegenheiten betreffen, die von den Betriebsvereinbarungen des aufnehmenden Betriebes nicht geregelt werden.“
* **§ 32 Abs 3 Satz 3 ArbVG:** „Eine solche Einzelvereinbarung kann zum Nachteil des Arbeitnehmers im Falle der Kündigung einer Betriebsvereinbarung nach dem Übergang, der rechtlichen Verselbständigung, dem Zusammenschluß oder der Aufnahme eines Betriebes oder Betriebsteiles (§ 31 Abs. 4 bis 7) nicht vor Ablauf eines Jahres nach dem Übergang, der Verselbständigung, dem Zusammenschluß oder der Aufnahme abgeschlossen werden.“
* **§ 97 Abs 2 ArbVG:** „Kommt in den in Abs. 1 Z 1 bis 6 und 6a bezeichneten Angelegenheiten zwischen Betriebsinhaber und Betriebsrat über den Abschluß, die Abänderung oder Aufhebung einer solchen Betriebsvereinbarung eine Einigung nicht zustande, so entscheidet – insoweit eine Regelung durch Kollektivvertrag oder Satzung nicht vorliegt – auf Antrag eines der Streitteile die Schlichtungsstelle.“
* **§ 97 Abs 4 ArbVG:** „Die Kündigung von Betriebsvereinbarungen gemäß Abs. 1 Z 18a oder 18b ist nur hinsichtlich jener Arbeitsverhältnisse wirksam, die nach dem Kündigungstermin begründet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfragen (Justiz, 26. 12. 2026, nur Rechtssätze): zu § 31 Abs 7 ein Treffer, zu § 97 Abs 4 keiner.

* **OGH RS0129992** (ECLI:AT:OGH0002:2015:RS0129992): Das Sonderkündigungsrecht des § 31 Abs 7 solle dem Erwerber ermöglichen, »Pensionszusagen des Veräußerers nicht übernehmen zu müssen«. Der im Rechtssatz genannte Vorbehalt nach § 5 AVRAG ist hier nicht modelliert.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 31 Abs 7 Satz 2 lässt nach einer Aufnahme Betriebsvereinbarungen nach § 97 Abs 1 Z 18, 18a oder 18b mit Monatsfrist kündigen; § 97 Abs 4 lässt die
  Kündigung nach Z 18a oder 18b nur für später begründete Arbeitsverhältnisse wirken. Wie beide zusammenwirken, entscheidet das Modell nicht:
  `kuendigungNachAufnahme` rechnet nur die Monatsfrist, `kuendigungWirktFuer` nur § 97 Abs 4.

## Befunde

* **Schlichtungsstelle (`arbvg_schlichtung_beispiele`):** Nur bei Z 1 bis 6 und 6a (auch 1a und 1b) und bei § 96a; nur auf Antrag, ohne Einigung und soweit weder Kollektivvertrag noch Satzung regelt.
* **Aufnahme (`arbvg_geltung_umstrukturierung`):** Nach Übergang, Verselbständigung und Zusammenschluss gilt die Betriebsvereinbarung weiter; nach der Aufnahme nur, soweit der aufnehmende Betrieb die Angelegenheit nicht regelt.
* **Kündigung nach Aufnahme (`arbvg_vorsorge_beispiele`):** Endet die Monatsfrist an einem freien Tag, ist der Tag der Wirkung offen.
* **Jahressperre (`arbvg_sperre_grenzen`):** Vor Ablauf eines Jahres nach dem Übergang darf keine nachteilige Einzelvereinbarung nach Kündigung abgeschlossen werden.

**Annahmen:** „Ein Jahr“ (§ 32 Abs 3 Satz 3) endet mit dem benennungsgleichen Tag; fällt er auf einen freien Tag, ist zwischen diesem und dem nächsten Werktag offen, ob die Sperre noch besteht (§ 169 ArbVG mit §§ 32, 33 AVG oder bloßer Zeitablauf). Die Angelegenheit, die eine Betriebsvereinbarung betrifft, gibt der Aufrufer an.

## Nicht modelliert

* Zusammensetzung und Verfahren der Schlichtungsstelle (`ArbVG.Schlichtungsstelle144`), der Vorbehalt nach AVRAG, die Verständigung der Stellen nach § 30 Abs 3 im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31, 32, 96, 96a, 97 ArbVG | `arbvg_schlichtung_beispiele`, `arbvg_geltung_umstrukturierung`, `arbvg_sperre_grenzen`, `arbvg_gegenstand97_schwellen`

namespace AustrianLawLean.ArbVG.Betriebsvereinbarung97

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Betriebsvereinbarung
open AustrianLawLean.ArbVG.Mitwirkung

/-! ## § 31: Verbindlichkeit, Heimarbeit, Umstrukturierung -/

/-- **§ 31 Abs 1:** Ist eine Bestimmung der Betriebsvereinbarung am Tag `tag` unmittelbar rechtsverbindlich? Nur wenn die Vereinbarung an diesem Tag
normative Wirkung hat, die Bestimmung nicht die Rechtsbeziehungen zwischen den Vertragsparteien regelt und der Fall im Geltungsbereich liegt. Das
Erlöschen rechnet `nachwirktFuer`.
@key p31/abs1 -/
def bestimmungVerbindlich (w : BvWirkung) (regeltVertragsparteien imGeltungsbereich : Wertung) (tag : Datum) : Wertung :=
  match w with
  | .keineNormativeWirkung => nein
  | .ab d => und (ofBool (d.le tag)) (und (nicht regeltVertragsparteien) imGeltungsbereich)
  | .offen => und offen (und (nicht regeltVertragsparteien) imGeltungsbereich)

/-- **§ 31 Abs 2:** Gilt die Betriebsvereinbarung für diese Person? Für Heimarbeiter nur, wenn und insoweit sie ausdrücklich einbezogen sind;
andere Arbeitnehmer nach dem Geltungsbereich. `ja` heißt: durch § 31 Abs 2 nicht ausgeschlossen.
@key p31/abs2 -/
def geltungFuerPerson (heimarbeiter : Bool) (ausdruecklichEinbezogen imGeltungsbereich : Wertung) : Wertung :=
  und imGeltungsbereich (if heimarbeiter then ausdruecklichEinbezogen else ja)

/-- Umstrukturierung nach § 31 Abs 4 bis 7. -/
inductive Umstrukturierung where
  /-- Übergang des Betriebes auf einen anderen Inhaber (Abs 4). -/
  | uebergang
  /-- Rechtliche Verselbständigung eines Betriebsteils (Abs 5). -/
  | verselbstaendigung
  /-- Zusammenschluss zu einem neuen Betrieb (Abs 6). -/
  | zusammenschluss
  /-- Aufnahme in einen anderen Betrieb (Abs 7). -/
  | aufnahme
  deriving DecidableEq, Repr

/-- **§ 31 Abs 4 bis 7 Satz 1:** Bleibt die Betriebsvereinbarung für diese Angelegenheit bestehen? Bei Übergang, Verselbständigung und Zusammenschluss
ja; bei der Aufnahme nur insoweit, als die Betriebsvereinbarungen des aufnehmenden Betriebs die Angelegenheit nicht regeln.
@key p31/abs4
@key p31/abs5
@key p31/abs6
@key p31/abs7/satz1 -/
def geltungNachUmstrukturierung (art : Umstrukturierung) (aufnehmendRegelt : Wertung) : Wertung :=
  match art with
  | .aufnahme => nicht aufnehmendRegelt
  | _ => ja

/-! ## § 31 Abs 7 Satz 2 und § 97 Abs 4: Kündigung betrieblicher Vorsorge -/

/-- Betriebliche Vorsorge nach § 97 Abs 1 Z 18, 18a, 18b oder eine andere Angelegenheit. -/
inductive Vorsorge where
  | z18
  | z18a
  | z18b
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 31 Abs 7 Satz 2:** Kann der Inhaber des aufnehmenden Betriebs kündigen, und wann wirkt das? Nur bei Z 18, 18a, 18b, nach einer Aufnahme; die
Kündigungsfrist ist ein Monat. Ob sie nach § 33 Abs 2 AVG von einem freien Tag hinausrückt, ist wie bei `Betriebsvereinbarung.fruehesterKuendigungstermin`
in beiden Lesarten gerechnet; weichen sie ab, `offen`. `nichtMoeglich`: dieses Kündigungsrecht besteht nicht.
@key p31/abs7/satz2 -/
def kuendigungNachAufnahme (k : AVG.Fristen.Kalender) (art : Umstrukturierung) (gegenstand : Vorsorge) (zugang : Datum) : BvKuendigung :=
  if art = .aufnahme ∧ gegenstand ≠ .sonstige then
    if Datum.ofTag (AVG.Fristen.fristEndeMonate k zugang 1) = zugang.plusMonate 1 then .wirktAb (zugang.plusMonate 1) else .offen
  else .nichtMoeglich

/-- **§ 97 Abs 4:** Wirkt die Kündigung für dieses Arbeitsverhältnis? Bei Z 18a und 18b nur, wenn es nach dem Kündigungstermin begründet wurde.
`true` heißt: durch Abs 4 nicht ausgeschlossen.
@key p97/abs4 -/
def kuendigungWirktFuer (gegenstand : Vorsorge) (begruendet kuendigungstermin : Datum) : Bool :=
  match gegenstand with
  | .z18a => kuendigungstermin.lt begruendet
  | .z18b => kuendigungstermin.lt begruendet
  | _ => true

/-! ## § 32: Nachwirkung für das einzelne Arbeitsverhältnis, Jahressperre, Kundmachung -/

/-- **§ 32 Abs 3 Satz 2:** Wirkt die gekündigte Vereinbarung für dieses Arbeitsverhältnis noch nach? Nur für Arbeitsverhältnisse, die unmittelbar vor
dem Erlöschen erfasst waren, und bis eine neue Betriebsvereinbarung wirksam oder mit diesem Arbeitnehmer eine neue Einzelvereinbarung abgeschlossen
ist. `n` ist `bvNachwirkung`.
@key p32/abs3/satz2 -/
def nachwirktFuer (n : BvNachwirkung) (vorherErfasst neueBetriebsvereinbarung neueEinzelvereinbarung : Bool) : Wertung :=
  if !vorherErfasst || neueBetriebsvereinbarung || neueEinzelvereinbarung then nein
  else match n with
    | .bisNeueRegelung => ja
    | .offen => offen
    | .keine => nein
    | .keinErloeschenDurchKuendigung => nein

/-- **§ 32 Abs 3 Satz 3:** Darf die nachteilige Einzelvereinbarung am Tag `abschluss` geschlossen werden? Die Sperre gilt nur nach einer Kündigung nach
Übergang, Verselbständigung, Zusammenschluss oder Aufnahme und nur zum Nachteil: bis zum Ablauf eines Jahres nach diesem Ereignis
(`ereignis`). `ja` heißt: nach Satz 3 nicht gesperrt.
@key p32/abs3/satz3 -/
def nachteiligeAbredeZulaessig (k : AVG.Fristen.Kalender) (kuendigungNachUmstrukturierung zumNachteil : Bool) (ereignis abschluss : Datum) : Wertung :=
  if !kuendigungNachUmstrukturierung || !zumNachteil then ja
  else
    let ohne := Datum.plusMonate ereignis 12
    let mit_ := Datum.ofTag (AVG.Fristen.fristEndeMonate k ereignis 12)
    if mit_.lt abschluss then ja
    else if ohne.lt abschluss then offen
    else nein

/-- Offene Pflichten nach dem Erlöschen. -/
inductive PflichtNachErloeschen where
  /-- Kundmachung im Betrieb nach § 30 Abs 1 (Auflegen oder Anschlag). -/
  | kundmachung
  /-- Verständigung der Stellen nach § 30 Abs 3 durch den Betriebsinhaber. -/
  | stellenVerstaendigen
  deriving DecidableEq, Repr

/-- **§ 32 Abs 4:** Was ist nach dem Erlöschen noch zu tun? Kundmachung im Betrieb und Verständigung der Stellen.
@key p32/abs4/satz1
@key p32/abs4/satz2 -/
def offenNachErloeschen (kundgemacht stellenVerstaendigt : Bool) : List PflichtNachErloeschen :=
  (if kundgemacht then [] else [.kundmachung]) ++ (if stellenVerstaendigt then [] else [.stellenVerstaendigen])

/-! ## § 96a Abs 3: Zusammenspiel mit § 96 -/

/-- **§ 96a Abs 3:** Ein Datensystem, das zugleich eine die Menschenwürde berührende Kontrolle ist, braucht die nicht ersetzbare Zustimmung nach § 96
(die Abs 1 und 2 des § 96a lassen sie unberührt).
@key p96a/abs3 -/
def zustimmungMit96 (m : Massnahme96) (auchKontrolleDieMenschenwuerdeBeruehrt : Wertung) : Zustimmungsbedarf :=
  match auchKontrolleDieMenschenwuerdeBeruehrt with
  | ja => .nichtErsetzbar
  | nein => zustimmungsbedarf m
  | offen => if zustimmungsbedarf m = .nichtErsetzbar then .nichtErsetzbar else .offen

/-! ## § 97: Gegenstände, Art und Schlichtungsstelle -/

/-- Die Angelegenheiten des § 97 Abs 1, Ziffer für Ziffer. -/
inductive Gegenstand97 where
  /-- Z 1: allgemeine Ordnungsvorschriften. -/
  | z1
  /-- Z 1a: Grundsätze der Beschäftigung überlassener Arbeitskräfte. -/
  | z1a
  /-- Z 1b: Auswahl der Mitarbeitervorsorgekasse. -/
  | z1b
  /-- Z 2: generelle Festsetzung von Arbeitszeit und Pausen. -/
  | z2
  /-- Z 3: Abrechnung und Auszahlung. -/
  | z3
  /-- Z 4: Folgen einer Betriebsänderung. -/
  | z4
  /-- Z 5: Teilnahme an der Verwaltung von Einrichtungen. -/
  | z5
  /-- Z 6: Benützung von Betriebseinrichtungen. -/
  | z6
  /-- Z 6a: Belastungen durch Nachtschwerarbeit. -/
  | z6a
  /-- Z 7: Vergabe von Werkwohnungen. -/
  | z7
  /-- Z 8: Verhütung von Unfällen und Berufskrankheiten. -/
  | z8
  /-- Z 9: menschengerechte Arbeitsgestaltung. -/
  | z9
  /-- Z 10: Verbrauch des Urlaubs. -/
  | z10
  /-- Z 11: Entgelt für die Teilnahme an Betriebsversammlungen. -/
  | z11
  /-- Z 12: Auslagenersatz und Aufwandsentschädigungen. -/
  | z12
  /-- Z 13: vorübergehende Verkürzung oder Verlängerung der Arbeitszeit. -/
  | z13
  /-- Z 14: Vorschlagswesen. -/
  | z14
  /-- Z 15: Zuwendungen aus besonderem Anlass. -/
  | z15
  /-- Z 16: Gewinnbeteiligung und Prämien. -/
  | z16
  /-- Z 17: Sicherung eingebrachter Gegenstände. -/
  | z17
  /-- Z 18: Pensions- und Ruhegeldleistungen außer Z 18a. -/
  | z18
  /-- Z 18a: Pensionskassen. -/
  | z18a
  /-- Z 18b: betriebliche Kollektivversicherung. -/
  | z18b
  /-- Z 19: Berufsausbildung, Schulungs- und Wohlfahrtseinrichtungen. -/
  | z19
  /-- Z 20: Beschwerdewesen. -/
  | z20
  /-- Z 21: Rechtsstellung bei Krankheit und Unfall. -/
  | z21
  /-- Z 22: Kündigungsfristen und Austrittsgründe. -/
  | z22
  /-- Z 23: wirtschaftliche Bedeutung eines Fachbereichs (§ 9 Abs 3). -/
  | z23
  /-- Z 23a: Beginn und Verlängerung der Beibehaltung der Zuständigkeit (§ 62b). -/
  | z23a
  /-- Z 24: Maßnahmen nach §§ 96 und 96a. -/
  | z24
  /-- Z 25: Frauenförderung und Vereinbarkeit. -/
  | z25
  /-- Z 26: Übertritt in das Abfertigungsrecht des BMVG. -/
  | z26
  /-- Z 27: Telearbeit. -/
  | z27
  deriving DecidableEq, Repr

/-- Zählt die Angelegenheit zu den Z 1 bis 6 und 6a (auch 1a und 1b, die zwischen 1 und 6 stehen)? -/
def bisZ6a : Gegenstand97 → Bool
  | .z1 | .z1a | .z1b | .z2 | .z3 | .z4 | .z5 | .z6 | .z6a => true
  | _ => false

/-- **Art der Betriebsvereinbarung je Angelegenheit (§ 97 Abs 1 und 2, §§ 32 Abs 2, 96 Abs 2, 96a Abs 2 Satz 2):** Z 1 bis 6a und Z 24 mit einer Maßnahme
des § 96a (`nach96a`) sind erzwingbar, soweit weder Kollektivvertrag noch Satzung regelt (sonst offen; § 96a Abs 2 Satz 2 verweist auf § 97 Abs 2);
Z 24 sonst folgt § 96; alle anderen sind fakultativ.
@key p97/abs1
@key p96a/abs2/satz2 -/
def sorteNach97 (g : Gegenstand97) (nach96a : Bool) (kvOderSatzungRegelt : Wertung) : BvSorte :=
  if g == .z24 && !nach96a then .zustimmungspflichtigNach96
  else if bisZ6a g || g == .z24 then
    match kvOderSatzungRegelt with
    | nein => .erzwingbar
    | _ => .offen
  else .fakultativ

/-- **Entscheidet die Schlichtungsstelle (§ 97 Abs 2, § 96a Abs 2 Satz 2, § 109 Abs 3 Satz 3)?** Nur in Angelegenheiten, für die das Gesetz sie zulässt
(`zulaessigeAngelegenheit`), wenn keine Einigung zustande kommt, soweit weder Kollektivvertrag noch Satzung regelt und auf Antrag eines Streitteils.
@key p97/abs2
@key p109/abs3/satz3 -/
def schlichtungsstelleEntscheidet (zulaessigeAngelegenheit einigung antrag : Bool) (kvOderSatzungRegelt : Wertung) : Wertung :=
  und (ofBool (zulaessigeAngelegenheit && !einigung && antrag)) (nicht kvOderSatzungRegelt)

/-- Ist die Schlichtungsstelle für die Angelegenheit vorgesehen (§ 97 Abs 2: Z 1 bis 6a; § 96a: Z 24 bei dessen Maßnahmen)? -/
def schlichtungVorgesehen (g : Gegenstand97) (nach96a : Bool) : Bool := bisZ6a g || (g == .z24 && nach96a)

/-- Tatsachen für die Angelegenheiten mit eigener Bedingung. -/
structure Bedingungen97 where
  /-- Geplante Änderung (für Z 4). -/
  aenderung : AenderungVorhaben
  /-- Wesentliche Nachteile für alle oder erhebliche Teile der Arbeitnehmerschaft (Z 4). -/
  wesentlicheNachteile : Wertung
  /-- Z 16: Es geht um ein System der Gewinnbeteiligung, nicht um Prämien und Entgelte. -/
  gewinnbeteiligungssystem : Bool
  /-- Z 16: Die Prämien und Entgelte sind nur für einzelne Arbeitnehmer. -/
  nurFuerEinzelne : Wertung
  /-- Z 16: Sie fallen unter § 96 Abs 1 Z 4. -/
  unter96Z4 : Wertung
  /-- Zahl der dauernd beschäftigten Arbeitnehmer (Abs 3). -/
  dauernd : Nat

/-- **Kann über die Angelegenheit eine Betriebsvereinbarung geschlossen werden (§ 97 Abs 1 und 3)?** Z 4 nach § 109 Abs 3 und erst ab 20, Z 7 erst ab 51,
bei Z 16 die Prämien und Entgelte nicht für einzelne und nicht, soweit § 96 Abs 1 Z 4 gilt (Lesart: beide Einschränkungen betreffen nach dem Satzbau
nur »diese Prämien und Entgelte«, nicht Gewinnbeteiligungssysteme); die übrigen Ziffern haben keine weitere Bedingung.
@key p97/abs3 -/
def gegenstandZulaessig97 (g : Gegenstand97) (b : Bedingungen97) : Wertung :=
  match g with
  | .z4 => betriebsvereinbarung109Moeglich b.aenderung b.wesentlicheNachteile b.dauernd
  | .z7 => ofBool (z7Anwendbar b.dauernd)
  | .z16 => if b.gewinnbeteiligungssystem then ja else und (nicht b.nurFuerEinzelne) (nicht b.unter96Z4)
  | _ => ja

/-! ## Beispiele -/

/-- Verlegung mit wesentlichen Nachteilen in einem Betrieb mit 100 Arbeitnehmern. -/
def beispielBedingungen100 : Bedingungen97 :=
  { aenderung := verlegung, wesentlicheNachteile := ja, gewinnbeteiligungssystem := false, nurFuerEinzelne := nein, unter96Z4 := nein, dauernd := 100 }

/-- **Satz (Abs 1, 2):** Verbindlich nur bei Wirkung, ohne Parteibezug und im Geltungsbereich; offene Wirkung bleibt offen, außer der Ausschluss steht fest. -/
theorem arbvg_verbindlich_beispiele :
    bestimmungVerbindlich (.ab ⟨2026, 3, 11⟩) nein ja ⟨2026, 3, 11⟩ = ja ∧ bestimmungVerbindlich (.ab ⟨2026, 3, 11⟩) nein ja ⟨2026, 3, 10⟩ = nein ∧
    bestimmungVerbindlich (.ab ⟨2026, 3, 11⟩) ja ja ⟨2026, 4, 1⟩ = nein ∧ bestimmungVerbindlich (.ab ⟨2026, 3, 11⟩) nein nein ⟨2026, 4, 1⟩ = nein ∧
    bestimmungVerbindlich .keineNormativeWirkung nein ja ⟨2026, 4, 1⟩ = nein ∧
    bestimmungVerbindlich .offen nein ja ⟨2026, 4, 1⟩ = offen ∧ bestimmungVerbindlich .offen ja ja ⟨2026, 4, 1⟩ = nein ∧
    geltungFuerPerson true nein ja = nein ∧ geltungFuerPerson true ja ja = ja ∧ geltungFuerPerson false nein ja = ja ∧
    geltungFuerPerson false ja nein = nein ∧ geltungFuerPerson true offen ja = offen := by
  decide

/-- **Satz (§ 31 Abs 4 bis 7):** Übergang, Verselbständigung und Zusammenschluss lassen die Vereinbarung bestehen; bei der Aufnahme nur, soweit nicht geregelt. -/
theorem arbvg_geltung_umstrukturierung :
    geltungNachUmstrukturierung .uebergang ja = ja ∧ geltungNachUmstrukturierung .verselbstaendigung ja = ja ∧
    geltungNachUmstrukturierung .zusammenschluss ja = ja ∧ geltungNachUmstrukturierung .aufnahme ja = nein ∧
    geltungNachUmstrukturierung .aufnahme nein = ja ∧ geltungNachUmstrukturierung .aufnahme offen = offen := by
  decide

/-- **Satz (§ 31 Abs 7 Satz 2, § 97 Abs 4):** Monatsfrist nach der Aufnahme nur für Z 18, 18a, 18b; bei Z 18a und 18b wirkt die Kündigung nur für
nach dem Termin begründete Arbeitsverhältnisse, bei Z 18 ist Abs 4 nicht einschlägig. -/
theorem arbvg_vorsorge_beispiele :
    kuendigungNachAufnahme kalender2026 .aufnahme .z18 ⟨2026, 3, 10⟩ = .wirktAb ⟨2026, 4, 10⟩ ∧
    kuendigungNachAufnahme kalender2026 .aufnahme .z18a ⟨2026, 3, 10⟩ = .wirktAb ⟨2026, 4, 10⟩ ∧
    kuendigungNachAufnahme kalender2026 .aufnahme .z18b ⟨2026, 5, 15⟩ = .wirktAb ⟨2026, 6, 15⟩ ∧
    -- 30. 5. 2026 ist ein Samstag: mit Verschiebung 1. 6., ohne 30. 5.
    kuendigungNachAufnahme kalender2026 .aufnahme .z18 ⟨2026, 4, 30⟩ = .offen ∧
    kuendigungNachAufnahme kalender2026 .aufnahme .z18 ⟨2026, 4, 29⟩ = .wirktAb ⟨2026, 5, 29⟩ ∧
    kuendigungNachAufnahme kalender2026 .uebergang .z18 ⟨2026, 3, 10⟩ = .nichtMoeglich ∧
    kuendigungNachAufnahme kalender2026 .aufnahme .sonstige ⟨2026, 3, 10⟩ = .nichtMoeglich ∧
    kuendigungWirktFuer .z18a ⟨2026, 6, 30⟩ ⟨2026, 6, 30⟩ = false ∧ kuendigungWirktFuer .z18a ⟨2026, 7, 1⟩ ⟨2026, 6, 30⟩ = true ∧
    kuendigungWirktFuer .z18b ⟨2020, 1, 1⟩ ⟨2026, 6, 30⟩ = false ∧ kuendigungWirktFuer .z18b ⟨2026, 7, 1⟩ ⟨2026, 6, 30⟩ = true ∧
    kuendigungWirktFuer .z18 ⟨2020, 1, 1⟩ ⟨2026, 6, 30⟩ = true ∧ kuendigungWirktFuer .sonstige ⟨2020, 1, 1⟩ ⟨2026, 6, 30⟩ = true := by
  decide +kernel

/-- **Satz (§ 32 Abs 3 Satz 2):** Nachwirkung nur für vorher erfasste Arbeitsverhältnisse bis zur neuen Regelung. -/
theorem arbvg_nachwirkt_beispiele :
    nachwirktFuer .bisNeueRegelung true false false = ja ∧ nachwirktFuer .bisNeueRegelung false false false = nein ∧
    nachwirktFuer .bisNeueRegelung true true false = nein ∧ nachwirktFuer .bisNeueRegelung true false true = nein ∧
    nachwirktFuer .offen true false false = offen ∧ nachwirktFuer .keine true false false = nein ∧
    nachwirktFuer .keinErloeschenDurchKuendigung true false false = nein := by
  decide

/-- **Satz (§ 32 Abs 3 Satz 3, Grenzen):** Übergang am 10. 3. 2026: am 10. 3. 2027 noch gesperrt, am 11. 3. frei. Übergang am 2. 1. 2026: der Jahrestag ist
ein Samstag; am 4. 1. 2027 offen, am 5. 1. frei. Ohne Nachteil oder ohne Kündigung nach Umstrukturierung nie gesperrt. -/
theorem arbvg_sperre_grenzen :
    nachteiligeAbredeZulaessig kalender2026 true true ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = nein ∧
    nachteiligeAbredeZulaessig kalender2026 true true ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ = ja ∧
    nachteiligeAbredeZulaessig kalender2026 true true ⟨2026, 1, 2⟩ ⟨2027, 1, 2⟩ = nein ∧
    nachteiligeAbredeZulaessig kalender2026 true true ⟨2026, 1, 2⟩ ⟨2027, 1, 4⟩ = offen ∧
    nachteiligeAbredeZulaessig kalender2026 true true ⟨2026, 1, 2⟩ ⟨2027, 1, 5⟩ = ja ∧
    nachteiligeAbredeZulaessig kalender2026 true false ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ = ja ∧
    nachteiligeAbredeZulaessig kalender2026 false true ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ = ja := by
  decide +kernel

/-- **Satz (§ 32 Abs 4, § 96a Abs 3):** Beide Pflichten einzeln; die Zustimmung nach § 96 geht vor, wenn die Menschenwürde berührt ist. -/
theorem arbvg_erloeschen_und_96 :
    offenNachErloeschen false false = [.kundmachung, .stellenVerstaendigen] ∧ offenNachErloeschen true false = [.stellenVerstaendigen] ∧
    offenNachErloeschen false true = [.kundmachung] ∧ offenNachErloeschen true true = [] ∧
    zustimmungMit96 (.datensystem ja nein) ja = .nichtErsetzbar ∧ zustimmungMit96 (.datensystem ja nein) nein = .ersetzbarDurchSchlichtungsstelle ∧
    zustimmungMit96 (.datensystem ja nein) offen = .offen ∧ zustimmungMit96 .disziplinarordnung offen = .nichtErsetzbar := by
  decide

/-- **Satz (Art der Vereinbarung):** erzwingbar nur Z 1 bis 6a ohne Kollektivvertrag; sonst fakultativ; Z 24 je nach § 96 oder § 96a. -/
theorem arbvg_sorte_beispiele :
    sorteNach97 .z1 false nein = .erzwingbar ∧ sorteNach97 .z1a false nein = .erzwingbar ∧ sorteNach97 .z1b false nein = .erzwingbar ∧
    sorteNach97 .z6a false nein = .erzwingbar ∧ sorteNach97 .z6 false ja = .offen ∧ sorteNach97 .z2 false offen = .offen ∧
    sorteNach97 .z7 false nein = .fakultativ ∧ sorteNach97 .z27 false ja = .fakultativ ∧ sorteNach97 .z24 true nein = .erzwingbar ∧ sorteNach97 .z24 true ja = .offen ∧
    sorteNach97 .z24 true offen = .offen ∧
    sorteNach97 .z24 false nein = .zustimmungspflichtigNach96 ∧ sorteNach97 .z3 false nein = .erzwingbar ∧
    sorteNach97 .z4 false nein = .erzwingbar ∧ sorteNach97 .z5 false nein = .erzwingbar := by
  decide

/-- **Satz (Schlichtungsstelle):** nur mit allen Voraussetzungen; vorgesehen für Z 1 bis 6a und § 96a. -/
theorem arbvg_schlichtung_beispiele :
    schlichtungsstelleEntscheidet true false true nein = ja ∧ schlichtungsstelleEntscheidet true true true nein = nein ∧
    schlichtungsstelleEntscheidet true false false nein = nein ∧ schlichtungsstelleEntscheidet false false true nein = nein ∧
    schlichtungsstelleEntscheidet true false true ja = nein ∧ schlichtungsstelleEntscheidet true false true offen = offen ∧
    schlichtungVorgesehen .z6a false = true ∧ schlichtungVorgesehen .z24 true = true ∧ schlichtungVorgesehen .z24 false = false ∧
    schlichtungVorgesehen .z8 true = false := by
  decide

/-- **Satz (Schwellen und Bedingungen):** Z 4 erst ab 20, Z 7 erst ab 51, Z 16 nicht für einzelne oder unter § 96 Abs 1 Z 4; Z 8 ohne Bedingung. -/
theorem arbvg_gegenstand97_schwellen :
    gegenstandZulaessig97 .z4 beispielBedingungen100 = ja ∧ gegenstandZulaessig97 .z4 { beispielBedingungen100 with dauernd := 19 } = nein ∧
    gegenstandZulaessig97 .z4 { beispielBedingungen100 with wesentlicheNachteile := nein } = nein ∧
    gegenstandZulaessig97 .z7 { beispielBedingungen100 with dauernd := 50 } = nein ∧ gegenstandZulaessig97 .z7 { beispielBedingungen100 with dauernd := 51 } = ja ∧
    gegenstandZulaessig97 .z16 beispielBedingungen100 = ja ∧ gegenstandZulaessig97 .z16 { beispielBedingungen100 with nurFuerEinzelne := ja } = nein ∧
    gegenstandZulaessig97 .z16 { beispielBedingungen100 with unter96Z4 := ja } = nein ∧
    gegenstandZulaessig97 .z16 { beispielBedingungen100 with gewinnbeteiligungssystem := true, nurFuerEinzelne := ja, unter96Z4 := ja } = ja ∧ gegenstandZulaessig97 .z8 { beispielBedingungen100 with dauernd := 5 } = ja := by
  decide

end AustrianLawLean.ArbVG.Betriebsvereinbarung97
