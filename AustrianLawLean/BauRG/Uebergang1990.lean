import AustrianLawLean.BauRG.Bestellung

/-!
# Übergangsbestimmungen der Novelle 1990 zum Bauzins (Art. III BauRG, BGBl. Nr. 258/1990)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, BauRG (Gesetzesnummer `10001732`): Art. 3 (`NOR12160263`).

Zitate:
* **Art. 3 Abs 2:** „Vereinbarungen über die Wertsicherung des Bauzinses, die vor dem Zeitpunkt des Inkrafttretens dieses Bundesgesetzes geschlossen worden sind und dem § 3 Abs. 2 BauRG in der Fassung dieses Bundesgesetzes entsprechen, sind von diesem Zeitpunkt an rechtswirksam.“
* **Art. 3 Abs 3 und 4:** „Zahlungen des Bauzinses, die vor dem Zeitpunkt des Inkrafttretens dieses Bundesgesetzes auf Grund einer Wertsicherungsvereinbarung geleistet worden sind, können wegen des Verstoßes gegen § 3 Abs. 2 BauRG in der bisher geltenden Fassung nicht zurückgefordert werden.“ „Abs. 3 ist auf anhängige Rechtsstreitigkeiten nur dann anzuwenden, wenn die Klage nach dem 31. März 1990 bei Gericht eingebracht worden ist.“
* **Art. 3 Abs 5:** „Der Grundeigentümer kann vom Bauberechtigten für die Zukunft die Erhöhung des Bauzinses auf ein angemessenes Ausmaß sowie eine Wertsicherung verlangen, soweit“ „der Baurechtsvertrag vor dem Inkrafttreten dieses Bundesgesetzes geschlossen worden ist,“ „der Bauzins offenbar unangemessen ist,“ „der Baurechtsvertrag keine oder eine solche Vereinbarung über die Wertsicherung des Bauzinses enthält, die dem § 3 Abs. 2 BauRG in der Fassung dieses Bundesgesetzes nicht entspricht, und“ „nach den Umständen, unter denen der Baurechtsvertrag geschlossen worden ist, angenommen werden kann, daß eine Wertsicherung vereinbart worden wäre, wenn sie zulässig gewesen wäre.“
* **Art. 3 Abs 6 und 7:** „Soweit sich der Grundeigentümer und der Bauberechtigte über die Erhöhung des Bauzinses nicht einigen, hat hierüber auf Antrag das für Zivilrechtssachen zuständige Bezirksgericht, in dessen Sprengel das Grundstück gelegen ist, zu entscheiden.“ „Hiefür gelten die allgemeinen Bestimmungen über das Verfahren außer Streitsachen mit den in § 37 Abs. 3 Z 6, 8 bis 10, 12, 13 und 15 bis 21 MRG genannten Besonderheiten.“ „Der Anspruch auf Erhöhung des Bauzinses erlischt, wenn er nicht binnen einem Jahr nach dem Inkrafttreten dieses Bundesgesetzes durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Aus den Abfragen „BauRG §3“ (22. 12. 2026), beide zur Fassung vor der Novelle bzw. zu ihr:

* **RS0052453** (OGH, 7 Ob 546/90; ECLI:AT:OGH0002:1990:RS0052453): »Die BauRGNov 1990 enthält eine authentische Interpretation des § 3 Abs 2 BauRg aF. Im Unterschied zum BauRG aF sind nunmehr Wertsicherungsvereinbarungen grundsätzlich zulässig.«
* **RS0052469** (OGH, 7 Ob 546/90; ECLI:AT:OGH0002:1990:RS0052469), zur alten Fassung: »Nach § 3 Abs 2 BauRG aF sind Wertsicherungsvereinbarungen verboten und rechtsunwirksam. Auf Grund solcher Wertsicherungsvereinbarungen bereits bezahlte Beträge können jedoch (jedenfalls bei geschäftlich genutzten Liegenschaften) auch dann nicht zurückgefordert werden, wenn die Klage vor dem 31.03.1990 bei Gericht eingebracht worden ist.«

Zu Art. III selbst wurde nicht gesondert abgefragt.

## Spannungen

### Rückforderung bei früher eingebrachter Klage
**Art:** Höchstgericht

**Wortlaut:** Art. III Abs 4 „Abs. 3 ist auf anhängige Rechtsstreitigkeiten nur dann anzuwenden, wenn die Klage nach dem 31. März 1990 bei Gericht eingebracht worden ist.“ (NOR12160263)

**Rechtsprechung:** RS0052469 (OGH 7 Ob 546/90, 7. 6. 1990): »Auf Grund solcher Wertsicherungsvereinbarungen bereits bezahlte Beträge können jedoch (jedenfalls bei geschäftlich genutzten Liegenschaften) auch dann nicht zurückgefordert werden, wenn die Klage vor dem 31.03.1990 bei Gericht eingebracht worden ist.«

**Modell:** `rueckforderungAusgeschlossen` rechnet nur Art. III und gibt für die früher eingebrachte, anhängige Klage `offen` (Abs 3 schließt sie nicht aus); die Rechtsprechung schließt sie jedenfalls bei Geschäftsliegenschaften dennoch aus.

## Befunde

* **Alte Wertsicherung wird wirksam (`wertsicherung1990_beispiele`):** Ein vor dem 1. Juli 1990 vereinbarter Index ist ab diesem Tag wirksam, vorher nicht; die Bindung an den Grundwert bleibt unwirksam.
* **Die Erhöhung des Bauzinses ist längst erloschen (`frist7_beispiele`):** Wer sie nicht bis Mitte 1991 anerkennen ließ oder einklagte, hat keinen Anspruch mehr; am 1. Juli 1991 selbst lässt das Modell es offen.

## Nicht modelliert

* @nicht-modelliert art3/abs8: Vollziehungsklausel (in `BauRG/Regime.lean` ebenso).
* Die Höhe des angemessenen Bauzinses (Wertung) und das Verfahren außer Streit selbst; die Besonderheiten des § 37 Abs 3 MRG sind nur als Liste der Ziffern geführt.

**Annahmen:** ‚Binnen einem Jahr‘ rechnet ab dem 1. Juli 1990 (§ 902 Abs 2 ABGB, *Lesart*: Ende am 1. Juli 1991 oder am 30. Juni 1991; dieser ist ein Sonntag); die Daten sind gültige Kalendertage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. III BauRGNov 1990, OGH RS0052453, RS0052469 | `wertsicherung1990_beispiele`, `rueckforderung_beispiele`, `erhoehung_beispiele`, `frist7_beispiele`

namespace AustrianLawLean.BauRG.Uebergang1990

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BauRG.Bestellung (Wertsicherung)
open AustrianLawLean.BauRG.Regime (inkraft1990)

/-- Art. III Abs 2: Ist eine Wertsicherungsvereinbarung am Tag `tag` wirksam? `none`: keine Wertsicherung vereinbart. Sie muss
    § 3 Abs 2 der neuen Fassung entsprechen (nicht am Wert von Grund und Boden hängen); vor dem 1. Juli 1990 geschlossene ist
    erst ab diesem Tag wirksam (vorher nach der alten Fassung unwirksam, RS0052469).
    @key 10001732/art3/abs2 -/
def wertsicherungWirksam (vereinbart : Datum) (w : Wertsicherung) (tag : Datum) : Option Bool :=
  match w with
  | .keine => none
  | .wertGrundstueck => some false
  | .sonstige => some (Datum.le inkraft1990 tag || !Datum.lt vereinbart inkraft1990)

/-- Art. III Abs 3 und 4: Ist die Rückforderung einer Bauzinszahlung, die vor dem 1. Juli 1990 auf Grund einer
    Wertsicherungsvereinbarung geleistet wurde, wegen des Verstoßes gegen § 3 Abs 2 der alten Fassung ausgeschlossen (`ja`)?
    Für spätere Zahlungen sagt Abs 3 nichts. Ohne Klage oder bei Klage ab dem 1. Juli 1990: ja. Bei einer am 1. Juli 1990
    anhängigen Klage nur, wenn sie nach dem 31. März 1990 eingebracht wurde, sonst offen (Abs 3 greift nicht, siehe Spannungen);
    eine frühere, damals nicht mehr anhängige Klage regelt Art. III nicht.
    @key 10001732/art3/abs3
    @key 10001732/art3/abs4 -/
def rueckforderungAusgeschlossen (gezahlt : Datum) (klage : Option Datum) (anhaengig : Bool) : Wertung :=
  if !Datum.lt gezahlt inkraft1990 then .offen
  else
    match klage with
    | none => .ja
    | some k =>
      if !Datum.lt k inkraft1990 then .ja
      else if anhaengig && Datum.lt ⟨1990, 3, 31⟩ k then .ja
      else .offen

/-- Die Umstände für die Erhöhung des Bauzinses (Art. III Abs 5). -/
structure Erhoehung where
  /-- Z 1: Tag des Baurechtsvertrags. -/
  vertrag : Datum
  /-- Z 2: Ist der Bauzins offenbar unangemessen? -/
  unangemessen : Wertung
  /-- Z 3: die Wertsicherung im Vertrag. -/
  wertsicherung : Wertsicherung
  /-- Z 4: Kann angenommen werden, dass eine Wertsicherung vereinbart worden wäre, wenn sie zulässig gewesen wäre? -/
  waereVereinbart : Wertung
  deriving DecidableEq, Repr

/-- Art. III Abs 5: Kann der Grundeigentümer die Erhöhung des Bauzinses auf ein angemessenes Ausmaß und eine Wertsicherung
    verlangen? Alle vier Ziffern: Vertrag vor dem 1. Juli 1990, Bauzins offenbar unangemessen, keine oder eine nicht § 3 Abs 2 neu
    entsprechende Wertsicherung, Annahme der Wertsicherung. ‚Soweit‘: Der Anspruch reicht so weit, wie die Voraussetzungen
    reichen; die Höhe rechnet das Modell nicht.
    @key 10001732/art3/abs5/satz1
    @key 10001732/art3/abs5/z1
    @key 10001732/art3/abs5/z2
    @key 10001732/art3/abs5/z3
    @key 10001732/art3/abs5/z4 -/
def erhoehungVerlangbar (e : Erhoehung) : Wertung :=
  Wertung.und (Wertung.ofBool (Datum.lt e.vertrag inkraft1990))
    (Wertung.und e.unangemessen
      (Wertung.und (Wertung.ofBool (e.wertsicherung != .sonstige)) e.waereVereinbart))

/-- Zuständiges Gericht. -/
inductive Gericht where
  | bezirksgerichtDesGrundstuecks
  deriving DecidableEq, Repr

/-- Art. III Abs 6 Satz 1: Einigen sich die Parteien nicht, entscheidet auf Antrag das Bezirksgericht, in dessen Sprengel das
    Grundstück liegt; bei Einigung sagt Abs 6 nichts.
    @key 10001732/art3/abs6/satz1 -/
def zustaendig6 (einig : Bool) : Option Gericht :=
  if einig then none else some .bezirksgerichtDesGrundstuecks

/-- Art. III Abs 6 Satz 2: Gehört die Ziffer des § 37 Abs 3 MRG zu den Besonderheiten? Z 6, 8 bis 10, 12, 13 und 15 bis 21.
    @key 10001732/art3/abs6/satz2 -/
def mrgBesonderheit (ziffer : Nat) : Bool :=
  ziffer == 6 || (decide (8 ≤ ziffer) && decide (ziffer ≤ 10)) || ziffer == 12 || ziffer == 13 ||
    (decide (15 ≤ ziffer) && decide (ziffer ≤ 21))

/-- Art. III Abs 7: Wahrt die Anerkennung (durch Vertrag oder Vergleich) oder gerichtliche Geltendmachung am Tag `tag` den
    Anspruch auf Erhöhung? Bis zum 30. Juni 1991 ja, am 1. Juli 1991 offen (zwei Lesarten des Fristendes), danach nein.
    @key 10001732/art3/abs7 -/
def anspruchGewahrt (tag : Datum) : Wertung :=
  WGG.UebergangBestand.fristBis ⟨1991, 7, 1⟩ ⟨1991, 6, 30⟩ tag

/-! ## Sätze -/

/-- **Abs 2, beide Seiten des Stichtags:** alter Index am 30. Juni 1990 unwirksam, ab 1. Juli wirksam; neue Vereinbarung sofort;
    Grundwertbindung nie; keine Vereinbarung: nichts zu beurteilen. -/
theorem wertsicherung1990_beispiele :
    wertsicherungWirksam ⟨1985, 1, 1⟩ .sonstige ⟨1990, 6, 30⟩ = some false ∧
    wertsicherungWirksam ⟨1985, 1, 1⟩ .sonstige ⟨1990, 7, 1⟩ = some true ∧
    wertsicherungWirksam ⟨1990, 7, 1⟩ .sonstige ⟨1990, 7, 1⟩ = some true ∧
    wertsicherungWirksam ⟨1990, 7, 1⟩ .sonstige ⟨1990, 6, 30⟩ = some true ∧
    wertsicherungWirksam ⟨1990, 8, 1⟩ .sonstige ⟨1989, 1, 1⟩ = some true ∧
    wertsicherungWirksam ⟨1985, 1, 1⟩ .wertGrundstueck ⟨2026, 1, 1⟩ = some false ∧
    wertsicherungWirksam ⟨1985, 1, 1⟩ .keine ⟨2026, 1, 1⟩ = none := by decide

/-- **Abs 3 und 4, Grenztage:** Zahlung am 30. Juni 1990: ohne Klage ausgeschlossen; anhängige Klage vom 1. April 1990 ebenfalls,
    vom 31. März 1990 offen; Klage ab 1. Juli 1990 ausgeschlossen; nicht mehr anhängige frühe Klage offen; Zahlung am
    1. Juli 1990 von Abs 3 nicht erfasst. -/
theorem rueckforderung_beispiele :
    rueckforderungAusgeschlossen ⟨1990, 6, 30⟩ none false = .ja ∧
    rueckforderungAusgeschlossen ⟨1990, 6, 30⟩ (some ⟨1990, 4, 1⟩) true = .ja ∧
    rueckforderungAusgeschlossen ⟨1990, 6, 30⟩ (some ⟨1990, 3, 31⟩) true = .offen ∧
    rueckforderungAusgeschlossen ⟨1990, 6, 30⟩ (some ⟨1990, 7, 1⟩) false = .ja ∧
    rueckforderungAusgeschlossen ⟨1990, 6, 30⟩ (some ⟨1990, 5, 1⟩) false = .offen ∧
    rueckforderungAusgeschlossen ⟨1990, 7, 1⟩ none false = .offen := by decide

/-- **Abs 5, jede Ziffer einzeln:** alle erfüllt ja; Vertrag am 1. Juli 1990, angemessener Bauzins, zulässiger Index oder
    verneinte Annahme: nein; offene Angemessenheit: offen. -/
theorem erhoehung_beispiele :
    erhoehungVerlangbar ⟨⟨1990, 6, 30⟩, .ja, .keine, .ja⟩ = .ja ∧
    erhoehungVerlangbar ⟨⟨1990, 6, 30⟩, .ja, .wertGrundstueck, .ja⟩ = .ja ∧
    erhoehungVerlangbar ⟨⟨1990, 7, 1⟩, .ja, .keine, .ja⟩ = .nein ∧
    erhoehungVerlangbar ⟨⟨1980, 1, 1⟩, .nein, .keine, .ja⟩ = .nein ∧
    erhoehungVerlangbar ⟨⟨1980, 1, 1⟩, .ja, .sonstige, .ja⟩ = .nein ∧
    erhoehungVerlangbar ⟨⟨1980, 1, 1⟩, .ja, .keine, .nein⟩ = .nein ∧
    erhoehungVerlangbar ⟨⟨1980, 1, 1⟩, .offen, .keine, .ja⟩ = .offen := by decide

/-- **Abs 6:** Gericht nur ohne Einigung; die Ziffern der Besonderheiten, beidseitig an den Lücken 7, 11, 14 und 22. -/
theorem zustaendig_beispiele :
    zustaendig6 false = some .bezirksgerichtDesGrundstuecks ∧ zustaendig6 true = none ∧
    mrgBesonderheit 5 = false ∧ mrgBesonderheit 6 = true ∧ mrgBesonderheit 7 = false ∧ mrgBesonderheit 8 = true ∧
    mrgBesonderheit 10 = true ∧ mrgBesonderheit 11 = false ∧ mrgBesonderheit 12 = true ∧ mrgBesonderheit 13 = true ∧
    mrgBesonderheit 14 = false ∧ mrgBesonderheit 15 = true ∧ mrgBesonderheit 21 = true ∧ mrgBesonderheit 22 = false := by decide

/-- **Abs 7, Grenztage:** 30. Juni 1991 ja, 1. Juli 1991 offen, 2. Juli 1991 nein. -/
theorem frist7_beispiele :
    anspruchGewahrt ⟨1991, 6, 30⟩ = .ja ∧ anspruchGewahrt ⟨1991, 7, 1⟩ = .offen ∧
    anspruchGewahrt ⟨1991, 7, 2⟩ = .nein := by decide

end AustrianLawLean.BauRG.Uebergang1990
