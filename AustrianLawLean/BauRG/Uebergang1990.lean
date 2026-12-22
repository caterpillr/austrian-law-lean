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

Volltextsuche „BauRGNov“ in den Rechtssätzen (Justiz, 14 Treffer), Entscheidungstexte dazu beim VfGH (3 Treffer) und die Abfrage
„BauRG §3“, alle am 22. 12. 2026. Sachlich einschlägig:

* **RS0101790** (OGH, 5 Ob 2128/96v; ECLI:AT:OGH0002:1996:RS0101790), zu Abs 5 Z 4: »Haben die Parteien eine - auch nach der BauRGNov 1990 unzulässige - Bodenwertklausel in den Baurechtsvertrag aufgenommen, so steht damit ihr seinerzeitiger Parteiwille, eine (irgendeine) Wertsicherung zu vereinbaren, ohnehin eindeutig fest. Es bedarf dann nicht mehr der zusätzlichen Feststellung von Umständen im Sinne der Z 4 des Art III Abs 5 BauRGNov 1990.« Trägt `erhoehungVerlangbar` bei `wertGrundstueck`.
* **RS0052447** (OGH, 5 Ob 86/93; ECLI:AT:OGH0002:1993:RS0052447), zu Z 4: »Im Fall der ausdrücklichen Feststellung, daß die Vereinbarung einer Wertsicherung bei Vertragsabschluß nur wegen der damaligen Unzulässigkeit einer solchen Vereinbarung unterblieb und beide Parteien im Falle der Zulässigkeit einer Wertsicherungsklausel eine solche vereinbart hätten, bedarf es nicht der Feststellung von Umständen im Sinne des Art III Abs 5 Z 4 BauRGNov 1990, auf Grund welcher eine solche Vereinbarung - ihre seinerzeitige Zulässigkeit vorausgesetzt - angenommen werden könnte.« Trägt das Feld `parteiwilleFestgestellt`.
* **RS0052441** (OGH, 5 Ob 44/95; ECLI:AT:OGH0002:1995:RS0052441): »Eine rechtlich oder faktisch unwirksame alte Goldklausel steht der Erhöhung des Bauzinses nach Maßgabe des Art III Abs 5 BauRGNov nicht entgegen.« Trägt das Feld `goldklauselUnwirksam`; ob eine Goldklausel unwirksam ist, ist Eingabe (RS0045792, OGH 5 Ob 44/95, hält die Goldklauseln in Schillingen und Kronen seit 1938 für illusorisch).
* **RS0052448** (OGH, 5 Ob 86/92; ECLI:AT:OGH0002:1992:RS0052448), zu Z 4: »so ist die davon ihr Erhöhungsrecht ableitende Antragstellerin hiefür nach den allgemeinen Grundsätzen behauptungspflichtig und beweispflichtig«. Die Beweislast für Z 4 trifft den, der die Erhöhung verlangt; `waereVereinbart = nein` heißt auch ‚nicht erwiesen‘. Maßgebend sind die Umstände bei Vertragsabschluss.
* **RS0052446** (OGH, 5 Ob 86/93; ECLI:AT:OGH0002:1993:RS0052446), zur Höhe: »Unter "angemessenem Ausmaß" des Bauzinses ist der dem inneren Geldwert entsprechende aufgewertete Betrag des seinerzeit vereinbarten Bauzinses zu verstehen.« Das Modell rechnet den Betrag nicht (Aufwertungsmaßstab offen).
* **RS0052443** und **RS0052444** (OGH, 5 Ob 529/94; ECLI:AT:OGH0002:1994:RS0052443, ECLI:AT:OGH0002:1994:RS0052444): Die Wertsteigerung ist vom Vertragsabschluss an zu rechnen; Z 2 wird weit gelesen (siehe Spannungen). `unangemessen` ist das Ergebnis dieser Würdigung.
* **RS0108005** (OGH, 5 Ob 192/97i; ECLI:AT:OGH0002:1997:RS0108005): »Gegen Art III Abs 5 und 6 BauRGNov 1990 bestehen keine verfassungsrechtlichen Bedenken.«
* **RS0039869** (OGH, 5 Ob 29/94; ECLI:AT:OGH0002:1994:RS0039869), zu Abs 6: Im Verfahren außer Streit gilt der beschränkte Untersuchungsgrundsatz (zugestandene Tatsachen). Nicht modelliert.
* **VfGH G 171/99** (30. 9. 2002, ECLI:AT:VFGH:2002:G171.1999): Individualantrag gegen Art. III und § 3 Abs 2 zurückgewiesen (anhängige Verfahren bzw. keine unmittelbare Betroffenheit); keine Sachentscheidung.
* **RS0052453** (OGH, 7 Ob 546/90; ECLI:AT:OGH0002:1990:RS0052453): »Die BauRGNov 1990 enthält eine authentische Interpretation des § 3 Abs 2 BauRg aF. Im Unterschied zum BauRG aF sind nunmehr Wertsicherungsvereinbarungen grundsätzlich zulässig.«
* **RS0052469** (OGH, 7 Ob 546/90; ECLI:AT:OGH0002:1990:RS0052469), zur alten Fassung: »Nach § 3 Abs 2 BauRG aF sind Wertsicherungsvereinbarungen verboten und rechtsunwirksam. Auf Grund solcher Wertsicherungsvereinbarungen bereits bezahlte Beträge können jedoch (jedenfalls bei geschäftlich genutzten Liegenschaften) auch dann nicht zurückgefordert werden, wenn die Klage vor dem 31.03.1990 bei Gericht eingebracht worden ist.«

## Spannungen

### Rückforderung bei früher eingebrachter Klage
**Art:** Höchstgericht

**Wortlaut:** Art. III Abs 4 „Abs. 3 ist auf anhängige Rechtsstreitigkeiten nur dann anzuwenden, wenn die Klage nach dem 31. März 1990 bei Gericht eingebracht worden ist.“ (NOR12160263)

**Rechtsprechung:** RS0052469 (OGH 7 Ob 546/90, 7. 6. 1990): »Auf Grund solcher Wertsicherungsvereinbarungen bereits bezahlte Beträge können jedoch (jedenfalls bei geschäftlich genutzten Liegenschaften) auch dann nicht zurückgefordert werden, wenn die Klage vor dem 31.03.1990 bei Gericht eingebracht worden ist.«

**Modell:** `rueckforderungAusgeschlossen` rechnet nur Art. III und gibt für die früher eingebrachte, anhängige Klage `offen` (Abs 3 schließt sie nicht aus); die Rechtsprechung schließt sie jedenfalls bei Geschäftsliegenschaften dennoch aus.

### „offenbar unangemessen“ und die Aufwertung eines noch nicht auffallend entwerteten Zinses
**Art:** Höchstgericht

**Wortlaut:** Art. III Abs 5 Z 2 „der Bauzins offenbar unangemessen ist,“ (NOR12160263)

**Rechtsprechung:** RS0052444 (OGH 5 Ob 529/94, 28. 6. 1994): Die Formulierung »scheint die Anhebung eines noch nicht auffallend entwerteten Entgelts nicht zuzulassen, doch bieten die dabei gebrauchten unbestimmten Gesetzesbegriffe einen Beurteilungsspielraum«.

**Modell:** `unangemessen` ist als `Wertung` Eingabe; wie weit der Spielraum reicht, entscheidet das Modell nicht.

## Befunde

* **Alte Wertsicherung wird wirksam (`wertsicherung1990_beispiele`):** Ein vor dem 1. Juli 1990 vereinbarter Index ist ab diesem Tag wirksam, vorher nicht und nie vor seiner Vereinbarung; die Bindung an den Grundwert bleibt unwirksam.
* **Die Erhöhung des Bauzinses ist längst erloschen (`frist7_beispiele`, `erhoehung_beispiele`):** Wer sie nicht bis 1. Juli 1991 anerkennen ließ oder einklagte, hat keinen Anspruch mehr.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 22. Dezember 2026. Die geänderten Definitionen (`wertsicherungWirksam`, `anspruchGewahrt`, `erhoehungVerlangbar`): 32 Mutanten, 32 gültig, 32 getötet.

## Nicht modelliert

* @nicht-modelliert art3/abs8: Vollziehungsklausel (in `BauRG/Regime.lean` ebenso).
* Die Höhe des angemessenen Bauzinses (Aufwertung nach RS0052446) und das Verfahren außer Streit selbst; die Besonderheiten des § 37 Abs 3 MRG sind nur als Liste der Ziffern geführt.

**Annahmen:** ‚Binnen einem Jahr nach dem Inkrafttreten‘ rechnet ab dem 1. Juli 1990: Das Ende fällt nach § 902 Abs 2 ABGB auf den 1. Juli 1991 (Montag) oder, anders gelesen, auf Sonntag, den 30. Juni 1991, und verschiebt sich dann nach § 903 Satz 3 ABGB (Vertrag, Vergleich, Klage) auf den 1. Juli 1991. Beide Lesarten führen zum selben Tag. Die Daten sind gültige Kalendertage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. III BauRGNov 1990, OGH RS0101790, RS0052447, RS0052441, RS0052448, RS0052453, RS0052469 | `wertsicherung1990_beispiele`, `rueckforderung_beispiele`, `erhoehung_beispiele`, `erhoehung_rechtsprechung`, `erhoehung_wahrung`, `frist7_beispiele`

namespace AustrianLawLean.BauRG.Uebergang1990

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BauRG.Bestellung (Wertsicherung)
open AustrianLawLean.BauRG.Regime (inkraft1990)

/-- Art. III Abs 2: Ist eine Wertsicherungsvereinbarung am Tag `tag` wirksam? `none`: keine Wertsicherung vereinbart. Sie muss
    § 3 Abs 2 der neuen Fassung entsprechen (nicht am Wert von Grund und Boden hängen). Sie ist ab dem späteren von
    Vereinbarungstag und 1. Juli 1990 wirksam (vorher nach der alten Fassung unwirksam, RS0052469; vor ihrer Vereinbarung nie).
    @key 10001732/art3/abs2 -/
def wertsicherungWirksam (vereinbart : Datum) (w : Wertsicherung) (tag : Datum) : Option Bool :=
  match w with
  | .keine => none
  | .wertGrundstueck => some false
  | .sonstige => some (Datum.le vereinbart tag && Datum.le inkraft1990 tag)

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

/-- Art. III Abs 7: Wie der Anspruch auf Erhöhung gewahrt wurde. -/
inductive Wahrung where
  /-- Durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht am Tag `tag`. -/
  | am (tag : Datum)
  /-- Weder anerkannt noch gerichtlich geltend gemacht. -/
  | keine
  /-- Nicht bekannt. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- Die Umstände für die Erhöhung des Bauzinses (Art. III Abs 5 und 7). -/
structure Erhoehung where
  /-- Z 1: Tag des Baurechtsvertrags. -/
  vertrag : Datum
  /-- Z 2: Ist der Bauzins offenbar unangemessen? Gemessen wird am aufgewerteten seinerzeit vereinbarten Bauzins (RS0052446,
      RS0052443, RS0052444). -/
  unangemessen : Wertung
  /-- Z 3: die Wertsicherung im Vertrag. -/
  wertsicherung : Wertsicherung
  /-- RS0052441: Enthält der Vertrag eine rechtlich oder faktisch unwirksame alte Goldklausel? -/
  goldklauselUnwirksam : Bool
  /-- RS0052447: Steht ausdrücklich fest, dass beide Parteien bei Zulässigkeit eine Wertsicherung vereinbart hätten? -/
  parteiwilleFestgestellt : Bool
  /-- Z 4: Kann angenommen werden, dass eine Wertsicherung vereinbart worden wäre, wenn sie zulässig gewesen wäre? `nein`: auch
      nicht erwiesen, denn die Beweislast trägt, wer die Erhöhung verlangt (RS0052448). -/
  waereVereinbart : Wertung
  /-- Abs 7: Wahrung des Anspruchs. -/
  wahrung : Wahrung
  deriving DecidableEq, Repr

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
    Anspruch auf Erhöhung? Bis einschließlich 1. Juli 1991 ja: Endet die Frist an diesem Montag, ist er der letzte Tag; endet sie am
    Sonntag, 30. Juni 1991, rückt sie nach § 903 Satz 3 ABGB auf den 1. Juli. Beide Lesarten führen zum selben Tag.
    @key 10001732/art3/abs7 -/
def anspruchGewahrt (tag : Datum) : Bool := Datum.le tag ⟨1991, 7, 1⟩

/-- Art. III Abs 5 und 7: Kann der Grundeigentümer am Tag `tag` die Erhöhung des Bauzinses auf ein angemessenes Ausmaß und eine
    Wertsicherung verlangen? Ab dem 1. Juli 1990 und nur, solange der Anspruch nicht nach Abs 7 erloschen ist (ungewahrt
    nach dem 1. Juli 1991: `nein`; Wahrung unbekannt: danach `offen`). Die vier Ziffern: Vertrag vor dem 1. Juli 1990, Bauzins
    offenbar unangemessen, keine oder eine nicht § 3 Abs 2 neu entsprechende Wertsicherung (eine unwirksame alte Goldklausel
    steht nicht entgegen, RS0052441), Annahme der Wertsicherung (bei einer Bodenwertklausel oder ausdrücklich festgestelltem
    Parteiwillen ohne weitere Umstände, RS0101790, RS0052447). ‚Soweit‘: Der Anspruch reicht so weit, wie die Voraussetzungen
    reichen; die Höhe rechnet das Modell nicht.
    @key 10001732/art3/abs5/satz1
    @key 10001732/art3/abs5/z1
    @key 10001732/art3/abs5/z2
    @key 10001732/art3/abs5/z3
    @key 10001732/art3/abs5/z4 -/
def erhoehungVerlangbar (e : Erhoehung) (tag : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (Datum.le inkraft1990 tag && Datum.lt e.vertrag inkraft1990))
    (Wertung.und e.unangemessen
      (Wertung.und (Wertung.ofBool (e.wertsicherung != .sonstige || e.goldklauselUnwirksam))
        (Wertung.und
          (if e.wertsicherung == .wertGrundstueck || e.parteiwilleFestgestellt then .ja else e.waereVereinbart)
          (match e.wahrung with
           | .am d => Wertung.ofBool (anspruchGewahrt d)
           | .keine => Wertung.ofBool (anspruchGewahrt tag)
           | .unbekannt => if anspruchGewahrt tag then .ja else .offen))))

/-! ## Sätze -/

/-- **Abs 2, beide Seiten des Stichtags:** alter Index am 30. Juni 1990 unwirksam, ab 1. Juli wirksam; neue Vereinbarung ab
    ihrem Tag, nie davor; Grundwertbindung nie; keine Vereinbarung: nichts zu beurteilen. -/
theorem wertsicherung1990_beispiele :
    wertsicherungWirksam ⟨1985, 1, 1⟩ .sonstige ⟨1990, 6, 30⟩ = some false ∧
    wertsicherungWirksam ⟨1985, 1, 1⟩ .sonstige ⟨1990, 7, 1⟩ = some true ∧
    wertsicherungWirksam ⟨1990, 7, 1⟩ .sonstige ⟨1990, 7, 1⟩ = some true ∧
    wertsicherungWirksam ⟨1990, 7, 1⟩ .sonstige ⟨1990, 6, 30⟩ = some false ∧
    wertsicherungWirksam ⟨1990, 8, 1⟩ .sonstige ⟨1990, 7, 31⟩ = some false ∧
    wertsicherungWirksam ⟨1990, 8, 1⟩ .sonstige ⟨1990, 8, 1⟩ = some true ∧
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

/-- Beispiel: Vertrag von 1980 ohne Wertsicherung, Bauzins offenbar unangemessen, Parteiwille nach Z 4 bejaht, Anspruch am
    1. März 1991 gerichtlich geltend gemacht. -/
def erhoehungMuster : Erhoehung :=
  ⟨⟨1980, 1, 1⟩, .ja, .keine, false, false, .ja, .am ⟨1991, 3, 1⟩⟩

/-- **Abs 5, jede Ziffer einzeln:** alle erfüllt ja; Tag vor dem 1. Juli 1990, Vertrag am 1. Juli 1990, angemessener Bauzins,
    zulässiger Index oder verneinte Annahme: nein; offene Angemessenheit: offen. -/
theorem erhoehung_beispiele :
    erhoehungVerlangbar erhoehungMuster ⟨1990, 7, 1⟩ = .ja ∧
    erhoehungVerlangbar erhoehungMuster ⟨1990, 6, 30⟩ = .nein ∧
    erhoehungVerlangbar { erhoehungMuster with vertrag := ⟨1990, 6, 30⟩ } ⟨2026, 1, 1⟩ = .ja ∧
    erhoehungVerlangbar { erhoehungMuster with vertrag := ⟨1990, 7, 1⟩ } ⟨2026, 1, 1⟩ = .nein ∧
    erhoehungVerlangbar { erhoehungMuster with unangemessen := .nein } ⟨2026, 1, 1⟩ = .nein ∧
    erhoehungVerlangbar { erhoehungMuster with unangemessen := .offen } ⟨2026, 1, 1⟩ = .offen ∧
    erhoehungVerlangbar { erhoehungMuster with wertsicherung := .sonstige } ⟨2026, 1, 1⟩ = .nein ∧
    erhoehungVerlangbar { erhoehungMuster with waereVereinbart := .nein } ⟨2026, 1, 1⟩ = .nein ∧
    erhoehungVerlangbar { erhoehungMuster with waereVereinbart := .offen } ⟨2026, 1, 1⟩ = .offen := by decide

/-- **Rechtsprechung zu Abs 5 als Eingaben:** Eine Bodenwertklausel oder ein ausdrücklich festgestellter Parteiwille ersetzt die
    Annahme nach Z 4 (RS0101790, RS0052447), auch wenn sie verneint ist; eine unwirksame Goldklausel steht nicht entgegen
    (RS0052441), die Annahme bleibt dort zu prüfen. -/
theorem erhoehung_rechtsprechung :
    erhoehungVerlangbar { erhoehungMuster with wertsicherung := .wertGrundstueck, waereVereinbart := .nein } ⟨2026, 1, 1⟩ = .ja ∧
    erhoehungVerlangbar { erhoehungMuster with parteiwilleFestgestellt := true, waereVereinbart := .nein } ⟨2026, 1, 1⟩ = .ja ∧
    erhoehungVerlangbar { erhoehungMuster with wertsicherung := .sonstige, goldklauselUnwirksam := true } ⟨2026, 1, 1⟩ = .ja ∧
    erhoehungVerlangbar
      { erhoehungMuster with wertsicherung := .sonstige, goldklauselUnwirksam := true, waereVereinbart := .nein }
      ⟨2026, 1, 1⟩ = .nein := by decide

/-- **Abs 5 mit Abs 7:** ungewahrt: bis 1. Juli 1991 noch verlangbar, danach nicht; Wahrung am 2. Juli 1991 zu spät; Wahrung
    unbekannt: danach offen. -/
theorem erhoehung_wahrung :
    erhoehungVerlangbar { erhoehungMuster with wahrung := .keine } ⟨1991, 7, 1⟩ = .ja ∧
    erhoehungVerlangbar { erhoehungMuster with wahrung := .keine } ⟨1991, 7, 2⟩ = .nein ∧
    erhoehungVerlangbar { erhoehungMuster with wahrung := .am ⟨1991, 7, 1⟩ } ⟨2026, 1, 1⟩ = .ja ∧
    erhoehungVerlangbar { erhoehungMuster with wahrung := .am ⟨1991, 7, 2⟩ } ⟨2026, 1, 1⟩ = .nein ∧
    erhoehungVerlangbar { erhoehungMuster with wahrung := .unbekannt } ⟨1991, 7, 1⟩ = .ja ∧
    erhoehungVerlangbar { erhoehungMuster with wahrung := .unbekannt } ⟨1991, 7, 2⟩ = .offen := by decide

/-- **Abs 6:** Gericht nur ohne Einigung; die Ziffern der Besonderheiten, beidseitig an den Lücken 7, 11, 14 und 22. -/
theorem zustaendig_beispiele :
    zustaendig6 false = some .bezirksgerichtDesGrundstuecks ∧ zustaendig6 true = none ∧
    mrgBesonderheit 5 = false ∧ mrgBesonderheit 6 = true ∧ mrgBesonderheit 7 = false ∧ mrgBesonderheit 8 = true ∧
    mrgBesonderheit 10 = true ∧ mrgBesonderheit 11 = false ∧ mrgBesonderheit 12 = true ∧ mrgBesonderheit 13 = true ∧
    mrgBesonderheit 14 = false ∧ mrgBesonderheit 15 = true ∧ mrgBesonderheit 21 = true ∧ mrgBesonderheit 22 = false := by decide

/-- **Abs 7, Grenztage:** bis einschließlich 1. Juli 1991 ja, am 2. Juli 1991 nein. -/
theorem frist7_beispiele :
    anspruchGewahrt ⟨1991, 6, 30⟩ = true ∧ anspruchGewahrt ⟨1991, 7, 1⟩ = true ∧
    anspruchGewahrt ⟨1991, 7, 2⟩ = false := by decide

end AustrianLawLean.BauRG.Uebergang1990
