import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StGB.Vermoegensrahmen

/-!
# Unvertretbare Darstellung und unvertretbare Prüfberichte bei bestimmten Verbänden (§§ 163a, 163b, 163c, 163d StGB)

Fassung: RIS, Gesamtfassung des StGB vom 13. Dezember 2026 (abgefragt am 15. Dezember 2026), CC BY 4.0, Strafgesetzbuch (StGB, BGBl. Nr. 60/1974, Gesetzesnummer `10002296`): § 163a (`NOR40173741`), § 163b (`NOR40173742`), § 163c (`NOR40173743`), § 163d (`NOR40173744`).

Das Modul prüft die unvertretbare Darstellung wesentlicher Informationen durch Entscheidungsträger bestimmter Verbände (§ 163a), die
unvertretbaren Berichte ihrer Prüfer (§ 163b), den Kreis der Verbände (§ 163c) und die tätige Reue (§ 163d). Der Prüfausgang ist
`Vermoegensrahmen.Ergebnis`: „Tatbestand nicht erfüllt“ ist nie „straflos“, fehlende Wertungen führen zu `offen`. Die Verweise auf
das Verbandsverantwortlichkeitsgesetz (Entscheidungsträger), das Unternehmensgesetzbuch (wesentliche Information, Aufklärungen) und
das Vereinsgesetz stehen als Eingaben des Aufrufers (Wertungen und Bool), nicht als eigene Modelle. Beteiligung (§ 12), Versuch
(§ 15) und Schuld prüft der Aufrufer getrennt.

Zitate:
* **§ 163a StGB Abs 1:** „Wer als Entscheidungsträger (§ 2 Abs. 1 Verbandsverantwortlichkeitsgesetz – VbVG, BGBl. I Nr. 151/2005) eines in § 163c angeführten Verbandes oder sonst als von einem Entscheidungsträger mit der Informationsdarstellung Beauftragter in […] einem Jahres- oder Konzernabschluss, einem Lage- oder Konzernlagebericht oder einem anderen an die Öffentlichkeit, an die Gesellschafter oder die Mitglieder, an ein aufsichtsberechtigtes Organ oder dessen Vorsitzenden gerichteten Bericht, […] einer öffentlichen Aufforderung zur Beteiligung an dem Verband, […] einem Vortrag oder einer Auskunft in der Haupt-, General- oder Mitgliederversammlung oder sonst einer Versammlung der Gesellschafter oder Mitglieder des Verbandes, […] Aufklärungen und Nachweisen (§ 272 Abs. 2 UGB) oder sonstigen Auskünften, die einem Prüfer (§ 163b Abs. 1) zu geben sind, oder […] einer Anmeldung zum Firmenbuch, die die Leistung von Einlagen auf das Gesellschaftskapital betrifft, […] eine die Vermögens-, Finanz- oder Ertragslage des Verbandes betreffende oder für die Beurteilung der künftigen Entwicklung der Vermögens-, Finanz- oder Ertragslage bedeutsame wesentliche Information (§ 189a Z 10 Unternehmensgesetzbuch – UGB, dRGBl. […] S. 219/1897), einschließlich solcher Umstände, die die Beziehung des Verbandes zu mit ihm verbundenen Unternehmen betreffen, in unvertretbarer Weise falsch oder unvollständig darstellt, ist, wenn dies geeignet ist, einen erheblichen Schaden für den Verband, dessen Gesellschafter, Mitglieder oder Gläubiger oder für Anleger herbeizuführen, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 163a StGB Abs 2:** „Ebenso ist zu bestrafen, wer als Entscheidungsträger einen Sonderbericht nicht erstattet, der angesichts der drohenden Gefährdung der Liquidität des Verbandes gesetzlich geboten ist.“
* **§ 163a StGB Abs 3:** „Mit Freiheitsstrafe bis zu drei Jahren ist zu bestrafen, wer die Tat nach Abs. 1 oder 2 in Bezug auf einen Verband begeht, dessen übertragbare Wertpapiere zum Handel an einem geregelten Markt eines Mitgliedstaats der Europäischen Union oder eines Vertragsstaats des Abkommens über den Europäischen Wirtschaftsraum im Sinn des Art. 4 Abs. 1 Nr. 21 der Richtlinie 2014/65/EU über Märkte für Finanzinstrumente sowie zur Änderung der Richtlinien 2002/92/EG und 2011/61/EU, ABl. […] Nr. L 173 vom 12. 6. 2014 S. 349, zugelassen sind.“
* **§ 163a StGB Abs 4:** „Wegen Beteiligung (§§ 12, 14) ist nicht zu bestrafen, wer schon nach § 163b mit Strafe bedroht ist.“
* **§ 163b StGB Abs 1:** „Wer als Abschlussprüfer, Gründungsprüfer, Sonderprüfer, Verschmelzungsprüfer, Spaltungsprüfer, Revisor, Stiftungsprüfer, Mitglied der Prüfungskommission (§ 40 ORF-Gesetz, BGBl. Nr. 379/1984) oder sonst als aufgrund verbandsrechtlicher Bestimmungen bestellter Prüfer mit vergleichbaren Funktionen eines in § 163c angeführten Verbandes in […] seinem Prüfungsbericht oder […] einem Vortrag oder einer Auskunft in der Haupt-, General- oder Mitgliederversammlung oder sonst einer Versammlung der Gesellschafter oder Mitglieder des Verbandes […] in unvertretbarer Weise wesentliche Informationen (§ 163a Abs. 1) falsch oder unvollständig darstellt oder verschweigt, dass der Jahres- oder Konzernabschluss, der Lage- oder Konzernlagebericht oder sonst der geprüfte Abschluss, Vertrag oder Bericht wesentliche Informationen (§ 163a Abs. 1) in unvertretbarer Weise falsch oder unvollständig darstellt, ist, wenn dies geeignet ist, einen erheblichen Schaden für den Verband, dessen Gesellschafter, Mitglieder oder Gläubiger oder für Anleger herbeizuführen, mit Freiheitsstrafe bis zu zwei Jahren zu bestrafen.“
* **§ 163b StGB Abs 2:** „Ebenso ist zu bestrafen, wer als Prüfer (Abs. 1) […] in unvertretbarer Weise einen inhaltlich unrichtigen Bestätigungsvermerk erteilt, wenn dies geeignet ist, einen erheblichen Schaden für den Verband, dessen Gesellschafter, Mitglieder oder Gläubiger oder für Anleger herbeizuführen, oder […] einen Bericht nicht erstattet, der angesichts der drohenden Bestandsgefährdung des Verbandes gesetzlich geboten ist.“
* **§ 163b StGB Abs 3:** „Nach Abs. 2 Z 1 ist nicht zu bestrafen, wer schon wegen der falschen oder unvollständigen Darstellung nach Abs. 1 mit Strafe bedroht ist. […] Nach Abs. 1 ist nicht zu bestrafen, wer schon wegen der Nichterstattung des Berichtes nach Abs. 2 Z 2 mit Strafe bedroht ist.“
* **§ 163b StGB Abs 4:** „Wer eine Tat nach Abs. 1 oder 2 als Prüfer eines in § 163a Abs. 3 angeführten Verbandes begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 163b StGB Abs 5:** „Wegen Beteiligung (§§ 12, 14) ist nicht zu bestrafen, wer schon nach § 163a mit Strafe bedroht ist.“
* **§ 163c StGB:** „Die §§ 163a und 163b sind auf folgende Verbände anzuwenden:“
* **§ 163c StGB:** „Gesellschaften mit beschränkter Haftung,“
* **§ 163c StGB:** „Aktiengesellschaften,“
* **§ 163c StGB:** „Europäische Gesellschaften (SE),“
* **§ 163c StGB:** „Genossenschaften,“
* **§ 163c StGB:** „Europäische Genossenschaften (SCE),“
* **§ 163c StGB:** „Versicherungsvereine auf Gegenseitigkeit,“
* **§ 163c StGB:** „große Vereine im Sinne des § 22 Abs. 2 des Vereinsgesetzes 2002, BGBl. I Nr. 66/2002,“
* **§ 163c StGB:** „offene Gesellschaften und Kommanditgesellschaften im Sinne des § 189 Abs. 1 Z 2 lit. a UGB,“
* **§ 163c StGB:** „Sparkassen,“
* **§ 163c StGB:** „Privatstiftungen,“
* **§ 163c StGB:** „die Stiftung nach dem ORF-Gesetz und“
* **§ 163c StGB:** „den in Z 1 bis 11 genannten Verbänden vergleichbare ausländische Verbände, deren übertragbare Wertpapiere zum Handel an einem geregelten Markt im Inland zugelassen sind oder die im Hinblick auf eine Zweigniederlassung im Inland im Firmenbuch eingetragen sind (§ 12 UGB).“
* **§ 163d StGB Abs 1:** „Nach § 163a ist nicht zu bestrafen, wer freiwillig die falschen Angaben richtig stellt oder die fehlenden Angaben nachträgt, […] im Fall eines Berichts an ein aufsichtsberechtigtes Organ (Abs. 1 Z 1), bevor die Sitzung des Organs beendet ist, […] in den Fällen des Abs. 1 Z 2, bevor sich jemand an dem Verband beteiligt hat, […] in den Fällen des Abs. 1 Z 3, bevor die Haupt-,General- oder Mitgliederversammlung oder sonst die Versammlung der Gesellschafter oder Mitglieder des Verbandes beendet ist, […] in den Fällen des Abs. 1 Z 4, bevor der betreffende Prüfer seinen Bericht vorgelegt hat, sowie […] in den Fällen des Abs. 1 Z 5, bevor die Eintragung im Firmenbuch angeordnet worden ist.“
* **§ 163d StGB Abs 2:** „Nach § 163b Abs. 1 Z 2 ist nicht zu bestrafen, wer freiwillig die verschwiegenen Angaben nachträgt, bevor die Haupt-,General- oder Mitgliederversammlung oder sonst die Versammlung der Gesellschafter oder Mitglieder des Verbandes beendet ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text: § 163a, § 163b, § 163c und § 163d je 0 Treffer. Nicht abgefragt: VwGH und VfGH. Es
gibt keine Rechtssätze zu diesen Paragraphen im Zwischenspeicher; das Modell folgt allein dem Wortlaut.

## Spannungen

Keine. Keine Rechtsprechung zu diesen Paragraphen gefunden.

**Wortlautfragen:**
* § 163d Abs 1 Z 1 nennt tätige Reue nur „im Fall eines Berichts an ein aufsichtsberechtigtes Organ“. Für die übrigen Berichte der Z 1
  von § 163a (Jahresabschluss, Bericht an die Öffentlichkeit, Gesellschafter oder Mitglieder) nennt § 163d keinen Zeitpunkt; das
  Modell gibt für sie keine tätige Reue (`Gelegenheit.andererBericht`). Ob das gewollt ist, sagt der Text nicht.
* § 163d Abs 2 nennt nur § 163b Abs 1 Z 2 (Vortrag oder Auskunft in der Versammlung) und das Nachtragen verschwiegener Angaben; für
  die übrigen Fälle des § 163b gibt es keine tätige Reue.

## Befunde

* **Verbände (`verband_erfasst`):** Der Kreis des § 163c umfasst zwölf Gruppen; große Vereine, Personengesellschaften nach § 189 Abs 1
  Z 2 lit a UGB und ausländische Verbände nur unter ihren Voraussetzungen.
* **Strafdrohung (`darstellung_rahmen`):** Bis zu zwei Jahren, bei börsennotierten Verbänden bis zu drei Jahren (§ 163a Abs 3, § 163b Abs 4).
* **Tätige Reue (`taetigeReue_bericht`):** Wirkt nur vor dem jeweils genannten Ereignis; bei sonstigen Berichten gibt es sie nicht.
* **Prüfer und Subsidiarität (`pruefer_subsidiaer`):** Wer wegen derselben Darstellung nach Abs 1 strafbar ist, ist nach Abs 2 Z 1 nicht zu
  bestrafen.

**Annahmen:**
* § 163a Abs 2 nennt nur den Entscheidungsträger (`entscheidungstraeger`), nicht den Beauftragten (`taeterkreis`). § 163d Abs 1 Satz 1 sagt „Nach § 163a“, die Ziffern nennen aber nur die Fälle des Abs 1 Z 1 bis 5; das Modell wendet die tätige Reue deshalb nur auf Abs 1 an (Lesart, nicht entschieden).
* Entscheidungsträger (§ 2 Abs 1 VbVG), wesentliche Information (§ 189a Z 10 UGB), Aufklärungen und Nachweise (§ 272 Abs 2 UGB) und die
  Verweise des § 163c sind Eingaben des Aufrufers.
* Strafdrohungen in ganzen Monaten.

## Nicht modelliert

* Zivilrechtliche und unternehmensrechtliche Folgen (Bilanzrecht), Beteiligung, Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 163a bis 163d StGB | `verband_erfasst`, `darstellung_rahmen`, `sonderbericht_abs2`, `taetigeReue_bericht`

namespace AustrianLawLean.StGB.Verbandsberichte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Vermoegensrahmen (Rahmen Ergebnis aus ausMitAufhebung)

/-! ## § 163c: Verbände -/

/-- Die Verbände des § 163c. Wo das Gesetz auf andere Vorschriften verweist (großer Verein, § 189 Abs 1 Z 2 lit a UGB), trägt der
    Konstruktor die Frage, ob der Verweis erfüllt ist. -/
inductive Verband where
  /-- Z 1: Gesellschaft mit beschränkter Haftung. -/
  | gmbh
  /-- Z 2: Aktiengesellschaft. -/
  | ag
  /-- Z 3: Europäische Gesellschaft (SE). -/
  | se
  /-- Z 4: Genossenschaft. -/
  | genossenschaft
  /-- Z 5: Europäische Genossenschaft (SCE). -/
  | sce
  /-- Z 6: Versicherungsverein auf Gegenseitigkeit. -/
  | versicherungsverein
  /-- Z 7: großer Verein im Sinn des § 22 Abs 2 des Vereinsgesetzes 2002 (`erfuellt`: der Verein ist groß im Sinn dieser Vorschrift). -/
  | verein (erfuellt : Bool)
  /-- Z 8: offene Gesellschaft oder Kommanditgesellschaft im Sinn des § 189 Abs 1 Z 2 lit a UGB (`erfuellt`: der Verweis ist
      erfüllt). -/
  | personengesellschaft (erfuellt : Bool)
  /-- Z 9: Sparkasse. -/
  | sparkasse
  /-- Z 10: Privatstiftung. -/
  | privatstiftung
  /-- Z 11: die Stiftung nach dem ORF-Gesetz. -/
  | orfStiftung
  /-- Z 12: vergleichbarer ausländischer Verband, dessen übertragbare Wertpapiere im Inland zum Handel an einem geregelten Markt
      zugelassen sind (`wertpapiere`) oder der im Hinblick auf eine Zweigniederlassung im Inland im Firmenbuch eingetragen ist
      (`zweigniederlassung`). -/
  | auslaendisch (wertpapiere zweigniederlassung : Bool)
  /-- Jeder andere Verband (etwa eine Einzelperson, ein kleiner Verein). -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 163c: Die §§ 163a und 163b sind auf die zwölf Gruppen anzuwenden.
    @key p163c/t1/satz1 p163c/z1 p163c/z2 p163c/z3 p163c/z4 p163c/z5 p163c/z6 p163c/z7 p163c/z8 p163c/z9 p163c/z10 p163c/z11 p163c/z12 -/
def Verband.erfasst : Verband → Bool
  | .verein e => e
  | .personengesellschaft e => e
  | .auslaendisch w z => w || z
  | .sonstiger => false
  | _ => true

/-- **Satz:** Der Kreis des § 163c mit seinen Voraussetzungen. -/
theorem verband_erfasst :
    Verband.gmbh.erfasst = true ∧ Verband.privatstiftung.erfasst = true ∧ Verband.sparkasse.erfasst = true ∧
    (Verband.verein true).erfasst = true ∧ (Verband.verein false).erfasst = false ∧
    (Verband.personengesellschaft true).erfasst = true ∧ (Verband.personengesellschaft false).erfasst = false ∧
    (Verband.auslaendisch true false).erfasst = true ∧ (Verband.auslaendisch false true).erfasst = true ∧
    (Verband.auslaendisch false false).erfasst = false ∧ Verband.sonstiger.erfasst = false := by decide

/-- Hat der Verband übertragbare Wertpapiere, die zum Handel an einem geregelten Markt eines Mitgliedstaats der EU oder EWR
    zugelassen sind? (§ 163a Abs 3) -/
structure Boersennotiert where
  zugelassen : Bool

/-! ## § 163a: Unvertretbare Darstellung -/

/-- Die Gelegenheit der Darstellung (§ 163a Abs 1 Z 1 bis 5). -/
inductive Gelegenheit where
  /-- Z 1: Bericht an ein aufsichtsberechtigtes Organ oder dessen Vorsitzenden (§ 163d Abs 1 Z 1). -/
  | berichtAnAufsichtsorgan
  /-- Z 1: Jahres- oder Konzernabschluss, Lagebericht oder anderer Bericht an die Öffentlichkeit, die Gesellschafter oder Mitglieder. -/
  | andererBericht
  /-- Z 2: öffentliche Aufforderung zur Beteiligung an dem Verband. -/
  | aufforderungBeteiligung
  /-- Z 3: Vortrag oder Auskunft in einer Versammlung der Gesellschafter oder Mitglieder. -/
  | versammlung
  /-- Z 4: Aufklärungen, Nachweise oder Auskünfte an einen Prüfer. -/
  | auskunftAnPruefer
  /-- Z 5: Anmeldung zum Firmenbuch über die Leistung von Einlagen. -/
  | firmenbuch
  /-- Keine dieser Gelegenheiten. -/
  | keine
  deriving DecidableEq, Repr

/-- Sachverhalt der unvertretbaren Darstellung. -/
structure Darstellung where
  verband : Verband
  /-- Abs 1: Täter ist Entscheidungsträger (§ 2 Abs 1 VbVG) oder von einem Entscheidungsträger mit der Informationsdarstellung
      beauftragt. -/
  taeterkreis : Bool
  /-- Abs 2: Täter ist Entscheidungsträger (der Beauftragte ist dort nicht genannt). -/
  entscheidungstraeger : Bool
  gelegenheit : Gelegenheit
  /-- Die Information betrifft die Vermögens-, Finanz- oder Ertragslage oder ist für die Beurteilung der künftigen Entwicklung
      bedeutsam und wesentlich (§ 189a Z 10 UGB), einschließlich der Beziehung zu verbundenen Unternehmen. -/
  wesentlicheInformation : Wertung
  /-- In unvertretbarer Weise falsch oder unvollständig dargestellt. -/
  unvertretbar : Wertung
  /-- Geeignet, einen erheblichen Schaden für den Verband, dessen Gesellschafter, Mitglieder, Gläubiger oder für Anleger
      herbeizuführen. -/
  geeignetErheblicherSchaden : Wertung
  /-- Abs 2: Ein gesetzlich gebotener Sonderbericht wegen drohender Gefährdung der Liquidität wird nicht erstattet. -/
  sonderberichtNichtErstattet : Wertung
  boerse : Boersennotiert

/-- § 163a Abs 1: Tatbestand der unvertretbaren Darstellung (Schlussteil: wesentliche Information, unvertretbar, Eignung zu erheblichem
    Schaden; der Schlussteil ist in der Gesamtfassung an Abkürzungen in zwei Sätze zerlegt).
    @key p163a/abs1/s1 -/
def abs1Erfuellt (t : Darstellung) : Wertung :=
  if t.gelegenheit = .keine then .nein
  else Wertung.und t.wesentlicheInformation (Wertung.und t.unvertretbar t.geeignetErheblicherSchaden)

/-- § 163a Abs 1: Darstellung durch den Täterkreis (Entscheidungsträger oder Beauftragter) eines erfassten Verbandes.
    @key p163a/abs1/satz1 p163a/abs1/z1 p163a/abs1/z2 p163a/abs1/z3 p163a/abs1/z4 p163a/abs1/z5 -/
def tatbestand163aAbs1 (t : Darstellung) : Wertung :=
  Wertung.und (Wertung.ofBool (t.verband.erfasst && t.taeterkreis)) (abs1Erfuellt t)

/-- § 163a Abs 2: Nichterstattung des gebotenen Sonderberichts; nur der Entscheidungsträger ist Täter, nicht der Beauftragte.
    @key p163a/abs2 -/
def tatbestand163aAbs2 (t : Darstellung) : Wertung :=
  Wertung.und (Wertung.ofBool (t.verband.erfasst && t.entscheidungstraeger)) t.sonderberichtNichtErstattet

/-- § 163a Abs 1 und 2: Tatbestand. -/
def tatbestand163a (t : Darstellung) : Wertung :=
  Wertung.oder (tatbestand163aAbs1 t) (tatbestand163aAbs2 t)

/-- § 163a Abs 1 und 3: bis zu zwei Jahren, bei börsennotiertem Verband bis zu drei Jahren.
    @key p163a/abs3 -/
def rahmen163a (t : Darstellung) : Rahmen := if t.boerse.zugelassen then Rahmen.bis' 36 else Rahmen.bis' 24

/-- § 163a: Prüfausgang. -/
def darstellung (t : Darstellung) : Ergebnis := aus (tatbestand163a t) (rahmen163a t)

/-- Beispiel: Der Geschäftsführer einer GmbH stellt im Jahresabschluss unvertretbar falsch dar. -/
def beispielDarstellung : Darstellung :=
  { verband := .gmbh, taeterkreis := true, entscheidungstraeger := true, gelegenheit := .andererBericht, wesentlicheInformation := .ja, unvertretbar := .ja,
    geeignetErheblicherSchaden := .ja, sonderberichtNichtErstattet := .nein, boerse := ⟨false⟩ }

/-- **Satz (Strafdrohung, feststehend schlägt offen):** Bis zwei Jahre, an der Börse bis drei Jahre; ohne erfassten Verband oder
    Täterkreis, ohne Gelegenheit oder ohne unvertretbare Darstellung ist der Tatbestand nicht erfüllt, auch bei offenen übrigen
    Merkmalen. -/
theorem darstellung_rahmen :
    darstellung beispielDarstellung = .strafbar (Rahmen.bis' 24) ∧
    darstellung { beispielDarstellung with boerse := ⟨true⟩ } = .strafbar (Rahmen.bis' 36) ∧
    darstellung { beispielDarstellung with verband := .sonstiger, unvertretbar := .offen } = .nichtErfuellt ∧
    darstellung { beispielDarstellung with taeterkreis := false } = .nichtErfuellt ∧
    darstellung { beispielDarstellung with gelegenheit := .keine, unvertretbar := .offen } = .nichtErfuellt ∧
    darstellung { beispielDarstellung with unvertretbar := .nein, geeignetErheblicherSchaden := .offen } = .nichtErfuellt ∧
    darstellung { beispielDarstellung with unvertretbar := .offen } = .offen := by decide

/-- **Satz (Sonderbericht, Abs 2):** Auch die Nichterstattung des gebotenen Sonderberichts genügt, ohne Darstellung. -/
theorem sonderbericht_abs2 :
    darstellung { beispielDarstellung with gelegenheit := .keine, sonderberichtNichtErstattet := .ja } =
      .strafbar (Rahmen.bis' 24) := by decide


/-! ## § 163d: Tätige Reue -/

/-- § 163d Abs 1: Wirkt die tätige Reue noch? Der Täter hat freiwillig berichtigt oder nachgetragen, und das für die Gelegenheit
    genannte Ereignis ist noch nicht eingetreten (Z 1: Sitzung des Organs beendet; Z 2: jemand hat sich am Verband beteiligt; Z 3:
    Versammlung beendet; Z 4: der Prüfer hat seinen Bericht vorgelegt; Z 5: Eintragung angeordnet). Für sonstige Berichte der
    Z 1 von § 163a und die Fälle ohne Gelegenheit gibt es keine tätige Reue nach Abs 1.
    @key p163d/abs1/satz1 p163d/abs1/z1 p163d/abs1/z2 p163d/abs1/z3 p163d/abs1/z4 p163d/abs1/z5 -/
def taetigeReue (g : Gelegenheit) (freiwilligBerichtigt ereignisEingetreten : Bool) : Bool :=
  match g with
  | .andererBericht => false
  | .keine => false
  | _ => freiwilligBerichtigt && !ereignisEingetreten

/-- **Satz:** Tätige Reue wirkt nur vor dem Ereignis und nur bei Freiwilligkeit; bei sonstigen Berichten gibt es sie nicht. -/
theorem taetigeReue_bericht :
    taetigeReue .berichtAnAufsichtsorgan true false = true ∧ taetigeReue .berichtAnAufsichtsorgan true true = false ∧
    taetigeReue .berichtAnAufsichtsorgan false false = false ∧ taetigeReue .andererBericht true false = false ∧
    taetigeReue .versammlung true false = true ∧ taetigeReue .firmenbuch true false = true ∧
    taetigeReue .auskunftAnPruefer true true = false ∧ taetigeReue .aufforderungBeteiligung true false = true ∧
    taetigeReue .keine true false = false := by decide

/-- § 163a mit tätiger Reue: Tatbestand erfüllt, aber nach § 163d nicht zu bestrafen. Die Reue knüpft an die Fälle des Abs 1 Z 1 bis 5
    (Ereignisse je Gelegenheit); für die Nichterstattung des Sonderberichts nach Abs 2 nennt § 163d keinen Zeitpunkt. Das Modell
    wendet die Reue deshalb nur auf Abs 1 an (Lesart); erfüllt die Tat auch Abs 2, wirkt sie nicht. -/
def darstellungMitReue (t : Darstellung) (freiwilligBerichtigt ereignisEingetreten : Bool) : Ergebnis :=
  ausMitAufhebung (tatbestand163a t)
    (Wertung.und (Wertung.ofBool (taetigeReue t.gelegenheit freiwilligBerichtigt ereignisEingetreten))
      (Wertung.nicht (tatbestand163aAbs2 t)))
    (rahmen163a t)

/-- **Satz:** Mit wirksamer tätiger Reue ist der Täter nicht zu bestrafen (`strafaufgehoben`, der Tatbestand bleibt erfüllt). -/
theorem darstellung_reue :
    darstellungMitReue { beispielDarstellung with gelegenheit := .versammlung } true false = .strafaufgehoben (Rahmen.bis' 24) ∧
    darstellungMitReue { beispielDarstellung with gelegenheit := .versammlung } true true = .strafbar (Rahmen.bis' 24) ∧
    darstellungMitReue beispielDarstellung true false = .strafbar (Rahmen.bis' 24) := by decide

/-- **Satz (Täterkreis bei Abs 2, Reue):** Der Beauftragte, der keinen Sonderbericht erstattet, ist nicht Täter nach Abs 2; die
    tätige Reue nach Abs 1 hilft bei der Nichterstattung nicht. -/
theorem sonderbericht_taeter_und_reue :
    darstellung { beispielDarstellung with gelegenheit := .keine, sonderberichtNichtErstattet := .ja, taeterkreis := true,
                                           entscheidungstraeger := false } = .nichtErfuellt ∧
    darstellungMitReue { beispielDarstellung with gelegenheit := .versammlung, sonderberichtNichtErstattet := .ja } true false =
      .strafbar (Rahmen.bis' 24) ∧
    darstellungMitReue { beispielDarstellung with gelegenheit := .versammlung } true false = .strafaufgehoben (Rahmen.bis' 24) ∧
    darstellungMitReue { beispielDarstellung with gelegenheit := .keine, sonderberichtNichtErstattet := .ja } true false =
      .strafbar (Rahmen.bis' 24) := by
  decide

/-! ## § 163b: Unvertretbare Berichte von Prüfern -/

/-- Art des Prüfers (§ 163b Abs 1). -/
inductive PrueferArt where
  | abschlusspruefer
  | gruendungspruefer
  | sonderpruefer
  | verschmelzungspruefer
  | spaltungspruefer
  | revisor
  | stiftungspruefer
  /-- Mitglied der Prüfungskommission nach § 40 ORF-Gesetz. -/
  | pruefungskommission
  /-- Sonst aufgrund verbandsrechtlicher Bestimmungen bestellter Prüfer mit vergleichbaren Funktionen (`vergleichbar`). -/
  | sonstigerPruefer (vergleichbar : Bool)
  /-- Kein Prüfer. -/
  | kein
  deriving DecidableEq, Repr

/-- Ist die Person Prüfer im Sinn des § 163b Abs 1? -/
def PrueferArt.istPruefer : PrueferArt → Bool
  | .sonstigerPruefer v => v
  | .kein => false
  | _ => true

/-- Welche Alternative wird geprüft? -/
inductive Alternative where
  /-- Abs 1: unvertretbare Darstellung im Prüfungsbericht oder in einer Versammlung, oder Verschweigen. -/
  | abs1
  /-- Abs 2 Z 1: unvertretbar unrichtiger Bestätigungsvermerk. -/
  | abs2z1
  /-- Abs 2 Z 2: gebotener Bericht bei drohender Bestandsgefährdung nicht erstattet. -/
  | abs2z2
  deriving DecidableEq, Repr

/-- Sachverhalt des § 163b. -/
structure Pruefbericht where
  verband : Verband
  pruefer : PrueferArt
  alternative : Alternative
  /-- Für Abs 1: im Prüfungsbericht oder im Vortrag oder in der Auskunft in der Versammlung (Z 1 oder Z 2). -/
  inBerichtOderVersammlung : Bool
  /-- Die wesentliche Information (§ 163a Abs 1) wird in unvertretbarer Weise falsch oder unvollständig dargestellt oder die
      unvertretbar falsche Darstellung des geprüften Werks verschwiegen (Abs 1) beziehungsweise der Bestätigungsvermerk ist
      unvertretbar unrichtig (Abs 2 Z 1) beziehungsweise der gebotene Bericht fehlt (Abs 2 Z 2). -/
  merkmal : Wertung
  /-- Geeignet, einen erheblichen Schaden herbeizuführen (Abs 1 und Abs 2 Z 1). -/
  geeignetErheblicherSchaden : Wertung
  /-- Dieselbe Tat ist schon nach der anderen Alternative mit Strafe bedroht (Abs 3: Abs 1 für Abs 2 Z 1, Abs 2 Z 2 für Abs 1). -/
  schonNachAndererAlternative : Bool
  /-- Prüfer eines in § 163a Abs 3 angeführten (börsennotierten) Verbandes. -/
  boerse : Boersennotiert

/-- § 163b Abs 1 und 2: Tatbestand.
    @key p163b/abs1/satz1 p163b/abs1/z1 p163b/abs1/z2 p163b/abs1/s1 p163b/abs2/satz1 p163b/abs2/z1 p163b/abs2/z2 -/
def tatbestand163b (t : Pruefbericht) : Wertung :=
  Wertung.und (Wertung.ofBool (t.verband.erfasst && t.pruefer.istPruefer))
    (match t.alternative with
     | .abs1 => Wertung.und (Wertung.ofBool t.inBerichtOderVersammlung) (Wertung.und t.merkmal t.geeignetErheblicherSchaden)
     | .abs2z1 => Wertung.und t.merkmal t.geeignetErheblicherSchaden
     | .abs2z2 => t.merkmal)

/-- § 163b Abs 1, 2 und 4: bis zu zwei Jahren, bei börsennotiertem Verband bis zu drei Jahren.
    @key p163b/abs4 -/
def rahmen163b (t : Pruefbericht) : Rahmen := if t.boerse.zugelassen then Rahmen.bis' 36 else Rahmen.bis' 24

/-- § 163b Abs 3: Nach der anderen Alternative bereits mit Strafe bedroht, dann nach dieser nicht zu bestrafen. Gilt nur für Abs 2 Z 1
    (nach Abs 1) und Abs 1 (nach Abs 2 Z 2); Abs 2 Z 2 ist nie betroffen.
    @key p163b/abs3/satz1 p163b/abs3/satz2 -/
def pruefbericht (t : Pruefbericht) : Ergebnis :=
  ausMitAufhebung (tatbestand163b t)
    (match t.alternative with
     | .abs2z2 => .nein
     | _ => Wertung.ofBool t.schonNachAndererAlternative)
    (rahmen163b t)

/-- § 163d Abs 2: Nach § 163b Abs 1 Z 2 ist nicht zu bestrafen, wer freiwillig die verschwiegenen Angaben nachträgt, bevor die
    Versammlung beendet ist.
    @key p163d/abs2 -/
def taetigeReuePruefer (freiwilligNachgetragen versammlungBeendet : Bool) : Bool := freiwilligNachgetragen && !versammlungBeendet

/-- Beispiel: Der Abschlussprüfer einer AG verschweigt im Prüfungsbericht die unvertretbare Darstellung. -/
def beispielPruefer : Pruefbericht :=
  { verband := .ag, pruefer := .abschlusspruefer, alternative := .abs1, inBerichtOderVersammlung := true, merkmal := .ja,
    geeignetErheblicherSchaden := .ja, schonNachAndererAlternative := false, boerse := ⟨false⟩ }

/-- **Satz (Prüfer und Subsidiarität):** Prüfer im Sinn der Aufzählung; bei derselben Tat nach der anderen Alternative ist nach
    Abs 2 Z 1 und nach Abs 1 nicht zu bestrafen (`strafaufgehoben`), nach Abs 2 Z 2 nie; ein Dritter, der kein Prüfer ist, erfüllt
    § 163b nicht. -/
theorem pruefer_subsidiaer :
    pruefbericht beispielPruefer = .strafbar (Rahmen.bis' 24) ∧
    pruefbericht { beispielPruefer with boerse := ⟨true⟩ } = .strafbar (Rahmen.bis' 36) ∧
    pruefbericht { beispielPruefer with alternative := .abs2z1, schonNachAndererAlternative := true } =
      .strafaufgehoben (Rahmen.bis' 24) ∧
    pruefbericht { beispielPruefer with alternative := .abs1, schonNachAndererAlternative := true } =
      .strafaufgehoben (Rahmen.bis' 24) ∧
    pruefbericht { beispielPruefer with alternative := .abs2z2, schonNachAndererAlternative := true } =
      .strafbar (Rahmen.bis' 24) ∧
    pruefbericht { beispielPruefer with pruefer := .kein } = .nichtErfuellt ∧
    pruefbericht { beispielPruefer with pruefer := .sonstigerPruefer false } = .nichtErfuellt ∧
    pruefbericht { beispielPruefer with pruefer := .sonstigerPruefer true } = .strafbar (Rahmen.bis' 24) ∧
    pruefbericht { beispielPruefer with merkmal := .offen } = .offen ∧
    pruefbericht { beispielPruefer with inBerichtOderVersammlung := false, merkmal := .offen } = .nichtErfuellt := by decide

/-- **Satz (Tätige Reue des Prüfers, Abs 2):** Wirksam nur freiwillig und vor Ende der Versammlung. -/
theorem taetigeReuePruefer_grenze :
    taetigeReuePruefer true false = true ∧ taetigeReuePruefer true true = false ∧ taetigeReuePruefer false false = false := by decide

/-! ## Beteiligung (§ 163a Abs 4, § 163b Abs 5) -/

/-- § 163a Abs 4 und § 163b Abs 5: Wegen Beteiligung (§§ 12, 14) ist nicht zu bestrafen, wer schon nach dem jeweils anderen Tatbestand
    mit Strafe bedroht ist.
    @key p163a/abs4 p163b/abs5 -/
def beteiligungStrafbar (beteiligt schonTaeterNachAndererNorm : Bool) : Bool := beteiligt && !schonTaeterNachAndererNorm

/-- **Satz:** Wer schon als Täter nach der anderen Norm bedroht ist, wird wegen Beteiligung nicht bestraft. -/
theorem beteiligung_subsidiaer :
    beteiligungStrafbar true false = true ∧ beteiligungStrafbar true true = false ∧ beteiligungStrafbar false false = false := by decide

/-- **Satz (Eignung zum erheblichen Schaden, Abs 1 und Abs 2 Z 1, nicht Abs 2 Z 2):** Ohne Eignung, einen erheblichen Schaden
    herbeizuführen, ist Abs 1 und Abs 2 Z 1 nicht erfüllt; beim fehlenden gebotenen Bericht (Abs 2 Z 2) verlangt der Text sie nicht. -/
theorem pruefbericht_eignung :
    pruefbericht { beispielPruefer with geeignetErheblicherSchaden := .nein } = .nichtErfuellt ∧
    pruefbericht { beispielPruefer with alternative := .abs2z1, geeignetErheblicherSchaden := .nein } = .nichtErfuellt ∧
    pruefbericht { beispielPruefer with alternative := .abs2z2, geeignetErheblicherSchaden := .nein } = .strafbar (Rahmen.bis' 24) := by
  decide

end AustrianLawLean.StGB.Verbandsberichte
