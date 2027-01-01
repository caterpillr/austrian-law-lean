import AustrianLawLean.GSVG.Verfahren
import AustrianLawLean.ASVG.Verfahrensarten354

/-!
# BSVG: Verfahren, Amtshilfe und Versicherungszuordnung (§§ 182 und 182a)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 182 (`NOR40217522`), § 182a (`NOR40196077`).

Ergänzend gelesen: ASVG §§ 361, 362, 366 und 367 in der Fassung am 31. Dezember 2013 (`NOR40125028`, `NOR40125029`,
`NOR12093915`, `NOR40125030`), die nach § 182 Z 3 weitergelten, § 74 ASGG und § 408 ASVG (`NOR40114503`) zur Reihenfolge bei der
Fortsetzung des Verfahrens.

Für Verfahren nach dem BSVG gilt der Siebente Teil des ASVG mit Abweichungen: Verwaltungsbehörden und Gerichte leisten
Verwaltungshilfe, Gemeinden und Finanzbehörden geben Auskunft, die §§ 361 ff gelten in der Fassung von Ende 2013, auch
Schwiegerkinder können ein Verfahren fortsetzen, ein Bescheid über das Aufrechnen alter Kostenbeteiligungen kann
unterbleiben, ein Senat beim Bundesverwaltungsgericht kann nicht beantragt werden. § 182a wendet die Regeln zur
Versicherungszuordnung sinngemäß an.

Personenkreis: nach dem BSVG Versicherte, Anspruchswerber, Pensionisten und Angehörige Verstorbener; die Regeln gelten für
jeden Jahrgang. Daten: die Funktionen rechnen die geltende Fassung (§ 182 seit 1. Juli 2020, § 182a seit 1. Juli 2017).

Zitate:
* **§ 182 Z 3 BSVG:** „die §§ 361, 362 Abs. 1, 2 und 4, 366 und 367 ASVG weiterhin in der am 31. Dezember 2013 geltenden
  Fassung anzuwenden sind“
* **§ 182 Z 4 BSVG:** „zur Fortsetzung des Verfahrens nach den Stiefkindern auch die Schwiegerkinder des Verstorbenen
  berechtigt sind, wenn sie mit dem Anspruchsberechtigten zur Zeit seines Todes in häuslicher Gemeinschaft gelebt haben“
* **§ 182 Z 6 BSVG:** „und der Versicherte die Erlassung eines Bescheides nicht binnen einem Jahr ab seiner Verständigung
  von der Aufrechnung beantragt“
* **§ 182 Z 7 BSVG:** „§ 414 Abs. 2 und 3 ASVG nicht anzuwenden ist.“
* **§ 182a BSVG:** „die §§ 412a bis 412e ASVG sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz, nur Rechtssätze): `BSVG §182` 5 Treffer, alle gelesen, `BSVG §182a` 0. VwGH, VfGH
und BVwG nicht abgefragt.
* OGH RS0085480 (`ECLI:AT:OGH0002:1991:RS0085480`): »Das Bestehen einer Formalversicherung darf von den Gerichten auch in
  einer Rechtsstreitigkeit nach § 65 Abs 1 Z 1 ASGG als Vorfrage beurteilt werden.« Gerechnet in `gerichtDarfVorfrage`.
* OGH RS0113671, RS0113672, RS0113173 und RS0113670 (`ECLI:AT:OGH0002:2000:RS0113671`, `ECLI:AT:OGH0002:2000:RS0113672`,
  `ECLI:AT:OGH0002:2000:RS0113173`, `ECLI:AT:OGH0002:2000:RS0113670`): Rehabilitation geht der Pension vor; wer eine mögliche
  und zumutbare Rehabilitation verweigert, bekommt die Pension nicht. Sie betreffen den Rehabilitationsanspruch, nicht die
  Verfahrensabweichungen, und sind hier nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 182 Z 3 nennt § 362 Abs 4 in der Fassung von Ende 2013; diese Fassung hat nur die Absätze 1 bis 3. Wie im GSVG-Modul
  sind die Ausnahmen des geltenden § 362 Abs 4 nicht gerechnet.
* § 182 Z 5 stellt bei der Feststellung der Zeiten (§ 108a) und der Erwerbsunfähigkeit (§ 124a) auf ‚außerhalb des
  Leistungsfeststellungsverfahrens auf Antrag‘ ab. Ob sich das auf beide bezieht, lässt der Satzbau offen; das Modell liest
  es für beide.

## Befunde

* **Schwiegerkinder können ein Verfahren fortsetzen (`bsvg_schwiegerkinder`).** Anders als nach dem ASVG allein.
* **Kein Senatsantrag (`bsvg_kein_senat`).**

## Annahmen und Lesarten

* ‚Nach den Stiefkindern‘ wird als Rang hinter den Stiefkindern und vor den Eltern gelesen, wie die Reihenfolge des § 408
  ASVG. Besteht niemand vor ihnen, sind die Schwiegerkinder berechtigt.
* ‚In den letzten vier Monaten fällig geworden‘: fällig nicht früher als vier Monate vor dem Tag der Aufrechnung. Das Jahr
  für den Bescheidantrag endet nach § 33 Abs 2 AVG am nächsten Werktag.
* Liegen die Voraussetzungen der Z 6 nicht vor, bleibt es bei § 367 Abs 2 ASVG (Fassung 2013): Bei einer Pension ist nach
  der entsprechenden Anwendung des Abs 1 jedenfalls ein Bescheid zu erlassen.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py (`-j 1`). 80 gültige Mutanten, 76 getötet. Die vier Überlebenden sind
gleichwertig: zwei Vertauschungen in symmetrischen Regeln (Kostenersatzantrag, Bescheid der Anstalt) und zwei
Ersetzungen im Wortlaut eines Docstrings. Übernommene Regeln tragen keine eigenen Mutanten.

## Nicht modelliert

@nicht-modelliert p182/t1/satz1: Verweis auf den Siebenten Teil des ASVG; die Regeln stehen in den ASVG-Modulen, hier sind nur die Abweichungen gerechnet

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 182 und 182a BSVG, OGH RS0085480 | `bsvg_schwiegerkinder`, `bsvg_bescheid_aufrechnung`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-! ## Z 1 und 2: Hilfe anderer Stellen -/

/-- Stelle, an die der Versicherungsträger herantritt. -/
inductive Stelle182 where
  | verwaltungsbehoerde
  | gericht
  | gemeinde
  /-- Behörde der Bundesfinanzverwaltung. -/
  | finanzbehoerde
  | sonstige
  deriving DecidableEq, Repr

/-- § 182 Z 1 Satz 1: Muss die Stelle dem Ersuchen entsprechen? Verwaltungsbehörden und Gerichte den im Vollzug des BSVG
    ergehenden Ersuchen des Versicherungsträgers im Rahmen ihrer Zuständigkeit; sonst sagt der Satz nichts.
    @key p182/z1/satz1 -/
def amtshilfe182 (s : Stelle182) (ersuchenImVollzugBsvg imRahmenDerZustaendigkeit : Bool) : Wertung :=
  if (s == .verwaltungsbehoerde || s == .gericht || s == .finanzbehoerde) && ersuchenImVollzugBsvg
  then ASVG.Verfahrensarten354.amtshilfePflicht imRahmenDerZustaendigkeit else offen

/-- § 182 Z 1 Satz 2: Muss der Versicherungsträger in gleicher Weise Verwaltungshilfe leisten? Gegenüber
    Verwaltungsbehörden und Gerichten, im Rahmen seiner Zuständigkeit; sonst sagt der Satz nichts.
    @key p182/z1/satz2 -/
def traegerHilft (ersucher : Stelle182) (imRahmenDerZustaendigkeit : Bool) : Wertung :=
  if ersucher == .verwaltungsbehoerde || ersucher == .gericht || ersucher == .finanzbehoerde
  then ASVG.Verfahrensarten354.amtshilfePflicht imRahmenDerZustaendigkeit else offen

/-- § 182 Z 2: Muss die Stelle die Tatsache bekanntgeben? Gemeinden und Behörden der Bundesfinanzverwaltung auf Anfrage alle
    Tatsachen aus ihrem Geschäftsbereich, die für die Versicherungs- und Beitragspflicht oder für Ansprüche aus der
    Kranken-, Pensions- oder Unfallversicherung bedeutend sind; sonst sagt die Ziffer nichts.
    @key p182/z2 -/
def auskunft182 (s : Stelle182) (aufAnfrage ausGeschaeftsbereich bedeutend : Bool) : Wertung :=
  if (s == .gemeinde || s == .finanzbehoerde) && aufAnfrage && ausGeschaeftsbereich && bedeutend then ja else offen

/-! ## Z 3: die Fassung von Ende 2013 -/

/-- § 182 Z 3 lit a: Gilt der Antrag vorrangig als Antrag auf Leistungen der Rehabilitation? Für den Antrag auf
    Erwerbsunfähigkeitspension und auf Feststellung der Erwerbsunfähigkeit nach § 124a (im GSVG § 133a).
    @key p182/z3/lita -/
def giltVorrangigAlsRehaAntrag : GSVG.Verfahren.PensionsAntrag → Bool := GSVG.Verfahren.giltVorrangigAlsRehaAntrag

/-- § 182 Z 3 lit b: Dürfen die nach § 73 Bezugsberechtigten die Kostenerstattungen (§ 80 Abs 2) und Pflegekostenzuschüsse
    (§ 93) beantragen, wenn der Anspruchsberechtigte vor der Antragstellung verstorben ist?
    @key p182/z3/litb -/
def kostenersatzAntragNach73 (verstorbenVorAntrag bezugsberechtigtNach73 : Bool) : Bool :=
  GSVG.Verfahren.kostenersatzAntragNach77 verstorbenVorAntrag bezugsberechtigtNach73

/-- § 182 Z 3: Ist der neue Antrag nach § 362 ASVG (Abs 1 und 2 in der Fassung von Ende 2013) zurückzuweisen? Regel wie
    im GSVG.
    @key p182/z3/satz1 -/
def neuantragZurueckzuweisen (f : ASVG.Leistungsantrag361.Fruehere) (ab antrag : Datum) (aenderung : Wertung)
    (erleichtert : Bool) : Wertung :=
  GSVG.Verfahren.neuantragZurueckzuweisen f ab antrag aenderung erleichtert

/-- § 182 Z 3 mit § 367 ASVG (Fassung 2013): Ist ein Bescheid zu erlassen?
    @key p182/z3/satz1 -/
def bescheidNoetig (s : GSVG.Verfahren.Antragsache) (v : ASVG.Bescheid367.Verlauf) : Wertung :=
  GSVG.Verfahren.bescheidNoetig s v

/-! ## Z 4: Schwiegerkinder -/

/-- § 182 Z 4 mit § 408 ASVG: Ist das Schwiegerkind zur Fortsetzung eines noch offenen Verfahrens berechtigt? Nur mit
    häuslicher Gemeinschaft zur Zeit des Todes, und erst nach den Stiefkindern: Ist jemand davor berechtigt (Ehegatte oder
    eingetragene Partner, leibliche, Wahl- oder Stiefkinder in häuslicher Gemeinschaft), noch nicht. Ob die Person als
    Erbin weiterführen kann, ist eine andere Frage.
    @key p182/z4 -/
def schwiegerkindFortsetzt (verfahrenOffen haeuslicheGemeinschaft jemandDavorBerechtigt : Bool) : Wertung :=
  if !verfahrenOffen then offen else ofBool (haeuslicheGemeinschaft && !jemandDavorBerechtigt)

/-! ## Z 5: Feststellungen als Leistungssache -/

/-- Welche Feststellung begehrt wird. -/
inductive Feststellung182 where
  /-- Versicherungs- und Schwerarbeitszeiten (§ 108a). -/
  | zeiten108a
  /-- Erwerbsunfähigkeit (§ 124a). -/
  | erwerbsunfaehigkeit124a
  /-- Auszahlungsanspruch des Ehegatten oder eingetragenen Partners (§ 71 Abs 4). -/
  | auszahlungsanspruch71
  deriving DecidableEq, Repr

/-- § 182 Z 5: Ist die Feststellung eine Leistungssache im Sinne des § 354 ASVG (Sozialrechtssache nach § 65 Z 4 ASGG)? Bei
    Zeiten und Erwerbsunfähigkeit außerhalb des Leistungsfeststellungsverfahrens auf Antrag des Versicherten, beim
    Auszahlungsanspruch auf Antrag des Ehegatten oder Partners; sonst sagt die Ziffer nichts.
    @key p182/z5 -/
def leistungssacheZ5 (f : Feststellung182) (ausserhalbLeistungsfeststellung antragVersicherter antragEhegatte : Bool) :
    Wertung :=
  match f with
  | .auszahlungsanspruch71 => if antragEhegatte then ja else offen
  | _ => if ausserhalbLeistungsfeststellung && antragVersicherter then ja else offen

/-! ## Z 6: Aufrechnung von Kostenbeteiligungen -/

/-- Worauf die aufgerechnete Kostenbeteiligung beruht. -/
inductive Kostenart where
  | aerztlicheHilfe
  | chirurgischeOderKonservierendeZahnbehandlung
  | andere
  deriving DecidableEq, Repr

/-- § 182 Z 6: Darf der Bescheid über die Aufrechnung auf die Pension unterbleiben? Wenn die Kostenbeteiligung für ärztliche
    Hilfe oder chirurgische oder konservierende Zahnbehandlung in den letzten vier Monaten fällig geworden ist und nicht
    binnen einem Jahr ab Verständigung ein Bescheid beantragt wird; sonst nicht. `verstaendigung := none`: noch nicht
    verständigt.
    @key p182/z6 -/
def bescheidDarfUnterbleiben (kosten : Kostenart) (faellig aufrechnung : Datum) (verstaendigung antrag : Option Datum) :
    Bool :=
  kosten != .andere && faellig.le aufrechnung && aufrechnung.le (faellig.plusMonate 4) &&
  (match antrag with
   | none => true
   | some a =>
     match verstaendigung with
     | none => false
     | some v => (fristendeAvg33 (v.plusMonate 12)).lt a)

/-- Letzter Tag, an dem der Bescheid über die Aufrechnung noch beantragt werden kann. -/
def bescheidAntragBis (verstaendigung : Datum) : Datum := fristendeAvg33 (verstaendigung.plusMonate 12)

/-! ## Z 7 -/

/-- § 182 Z 7: Kann nach § 414 Abs 2 ASVG ein Senat beim Bundesverwaltungsgericht beantragt werden? § 414 Abs 2 und 3 sind
    nicht anzuwenden.
    @key p182/z7 -/
def senatsantragMoeglich : Wertung := GSVG.Verfahren.senatsantragMoeglich

/-! ## Wer entscheidet: Vorfragen vor Gericht -/

/-- Vorfrage, die in einem Rechtsstreit beim Arbeits- und Sozialgericht auftaucht. -/
inductive Vorfrage182 where
  /-- Versicherungspflicht, -berechtigung, Beginn und Ende der Versicherung (§ 355 Z 1 ASVG). -/
  | versicherungspflicht
  | formalversicherung
  deriving DecidableEq, Repr

/-- OGH RS0085480 mit § 74 Abs 1 ASGG: Darf das Gericht die Vorfrage selbst beurteilen? Die Formalversicherung ja; sind
    Versicherungspflicht, Berechtigung, Beginn oder Ende der Versicherung strittig, muss es das Verfahren unterbrechen, bis
    darüber im Verwaltungsverfahren rechtskräftig entschieden ist. -/
def gerichtDarfVorfrage : Vorfrage182 → Bool
  | .formalversicherung => true
  | .versicherungspflicht => false

/-! ## § 182a: Versicherungszuordnung -/

/-- § 182a Satz 2: Muss der Versicherungsträger die Pflichtversicherung nach dem BSVG mit Bescheid feststellen, wenn
    Krankenversicherungsträger und Versicherungsträger sie bejahen (§ 412c Abs 1 Z 2 ASVG)? Sonst sagt der Satz nichts.
    @key p182a/t1/satz2 -/
def bescheidDerSvsNoetig (kasseBejahtBsvg svsBejahtBsvg : Bool) : Wertung :=
  GSVG.Verfahren.bescheidDerSvsNoetig kasseBejahtBsvg svsBejahtBsvg

/-- § 182a Satz 1: Sind die Träger nach § 412c ASVG sinngemäß an die Beurteilung gebunden? Nicht mehr, wenn sich der
    maßgebliche Sachverhalt geändert hat.
    @key p182a/t1/satz1 -/
def gebunden182a (e : ASVG.Verwaltungsverfahren410.Ergebnis) (sachverhaltGeaendert : Bool) : Bool :=
  GSVG.Verfahren.gebunden194b e sachverhaltGeaendert

/-! ## Sätze -/

/-- Schwiegerkinder setzen fort, wenn sie im gemeinsamen Haushalt waren und niemand vor ihnen da ist. -/
theorem bsvg_schwiegerkinder :
    schwiegerkindFortsetzt true true false = ja ∧ schwiegerkindFortsetzt true false false = nein ∧
    schwiegerkindFortsetzt true true true = nein ∧ schwiegerkindFortsetzt false true false = offen := by decide

/-- § 182 Z 6 an den Grenzen: vier Monate Fälligkeit und ein Jahr Antragsfrist. -/
theorem bsvg_bescheid_aufrechnung :
    bescheidDarfUnterbleiben .aerztlicheHilfe ⟨2027, 1, 10⟩ ⟨2027, 5, 10⟩ none none = true ∧
    bescheidDarfUnterbleiben .aerztlicheHilfe ⟨2027, 1, 10⟩ ⟨2027, 5, 11⟩ none none = false ∧
    bescheidDarfUnterbleiben .aerztlicheHilfe ⟨2027, 5, 11⟩ ⟨2027, 5, 10⟩ none none = false ∧
    bescheidDarfUnterbleiben .chirurgischeOderKonservierendeZahnbehandlung ⟨2027, 5, 10⟩ ⟨2027, 5, 10⟩ none none = true ∧
    bescheidDarfUnterbleiben .andere ⟨2027, 5, 10⟩ ⟨2027, 5, 10⟩ none none = false ∧
    bescheidDarfUnterbleiben .aerztlicheHilfe ⟨2027, 5, 10⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 6, 7⟩) (some ⟨2028, 6, 7⟩) = false ∧
    bescheidDarfUnterbleiben .aerztlicheHilfe ⟨2027, 5, 10⟩ ⟨2027, 6, 1⟩ (some ⟨2027, 6, 7⟩) (some ⟨2028, 6, 8⟩) = true ∧
    bescheidDarfUnterbleiben .aerztlicheHilfe ⟨2027, 5, 10⟩ ⟨2027, 6, 1⟩ none (some ⟨2028, 6, 8⟩) = false ∧
    bescheidAntragBis ⟨2027, 6, 7⟩ = ⟨2028, 6, 7⟩ ∧ bescheidAntragBis ⟨2027, 6, 10⟩ = ⟨2028, 6, 12⟩ := by decide +kernel

/-- Kein Senat, und das Gericht darf nur die Formalversicherung selbst beurteilen. -/
theorem bsvg_kein_senat :
    senatsantragMoeglich = nein ∧ gerichtDarfVorfrage .formalversicherung = true ∧
    gerichtDarfVorfrage .versicherungspflicht = false := by decide

/-- Amtshilfe und Auskunft. -/
theorem bsvg_hilfe_beispiele :
    amtshilfe182 .verwaltungsbehoerde true true = ja ∧ amtshilfe182 .gericht true true = ja ∧
    amtshilfe182 .finanzbehoerde true true = ja ∧ amtshilfe182 .gemeinde true true = offen ∧
    amtshilfe182 .gericht false true = offen ∧ amtshilfe182 .gericht true false = offen ∧
    traegerHilft .verwaltungsbehoerde true = ja ∧ traegerHilft .gericht true = ja ∧ traegerHilft .finanzbehoerde true = ja ∧
    traegerHilft .gemeinde true = offen ∧ traegerHilft .gericht false = offen ∧
    auskunft182 .gemeinde true true true = ja ∧ auskunft182 .finanzbehoerde true true true = ja ∧
    auskunft182 .gericht true true true = offen ∧ auskunft182 .gemeinde false true true = offen ∧
    auskunft182 .gemeinde true false true = offen ∧ auskunft182 .gemeinde true true false = offen := by decide

/-- Anträge, Bescheide und Leistungssachen. -/
theorem bsvg_antraege_beispiele :
    giltVorrangigAlsRehaAntrag .erwerbsunfaehigkeitspension = true ∧ giltVorrangigAlsRehaAntrag .alterspension = false ∧
    kostenersatzAntragNach73 true true = true ∧ kostenersatzAntragNach73 true false = false ∧
    kostenersatzAntragNach73 false true = false ∧
    neuantragZurueckzuweisen .rehaOderPensionMinderung ⟨2025, 3, 10⟩ ⟨2026, 9, 9⟩ nein false = ja ∧
    neuantragZurueckzuweisen .rehaOderPensionMinderung ⟨2025, 3, 10⟩ ⟨2026, 9, 11⟩ nein false = nein ∧
    neuantragZurueckzuweisen .feststellungKeineInvaliditaet ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ nein false = offen ∧
    bescheidNoetig (.asvg .pension) ⟨false, false, false⟩ = ja ∧
    bescheidNoetig (.asvg (.medizinischeRehaPv true)) ⟨false, true, true⟩ = offen ∧
    leistungssacheZ5 .zeiten108a true true false = ja ∧ leistungssacheZ5 .erwerbsunfaehigkeit124a true true false = ja ∧
    leistungssacheZ5 .zeiten108a false true false = offen ∧ leistungssacheZ5 .zeiten108a true false true = offen ∧
    leistungssacheZ5 .auszahlungsanspruch71 false false true = ja ∧
    leistungssacheZ5 .auszahlungsanspruch71 true true false = offen := by decide +kernel

/-- § 182a: Bescheid bei Einigkeit über das BSVG, Bindung nur bei unverändertem Sachverhalt. -/
theorem bsvg_zuordnung_beispiele :
    bescheidDerSvsNoetig true true = ja ∧ bescheidDerSvsNoetig true false = offen ∧ bescheidDerSvsNoetig false true = offen ∧
    gebunden182a .einigTraeger false = true ∧ gebunden182a .einigTraeger true = false := by decide

end AustrianLawLean.BSVG.Verfahren
