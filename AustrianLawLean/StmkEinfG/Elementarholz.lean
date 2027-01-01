import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermark, Einforstungs-Landesgesetz 1983: Elementarholz und Vorausbezüge (§§ 11, 17, 45, 46)

Steiermärkisches Einforstungs-Landesgesetz 1983 (Gesetzesnummer `20000917`), Wortlaut aus dem RIS (abgerufen am 30. und 31. Dezember 2026).

Fassungen: § 11 `LST40013597` (seit 28. August 2008), § 17 `LST40013602` (seit 22. Jänner 1983), § 45 `LST40013631` und § 46 `LST40013632`
(beide seit 22. Jänner 1983).

Wortlaut (Auszug):

* § 45 Abs 1 Satz 1: „… der Agrarbehörde und dem Verpflichteten das Elementarereignis zu melden und zwar, unbeschadet der Bestimmungen des
  § 46, wenn Baulichkeiten des Heimgutes selbst betroffen sind, innerhalb vier Wochen nach dem Elementarereignisse, wenn der Schaden aber
  andere, insbesondere abgelegene Bauten betraf, innerhalb vier Wochen, nachdem ihm der Schadensfall bekannt geworden ist.“
* § 45 Abs 5 Satz 1: „Das Höchstausmaß der Elementarholzgebühr bildet die Holzmenge, die zur Zeit der Errichtung der Regulierungsurkunde
  eingebaut war.“
* § 45 Abs 8 Satz 1: „… so gebührt dem Berechtigten das zur Verbauung gelangende Holz bis zum Höchstausmaß der tatsächlichen Gebühr.“
* § 46 Abs 1: „Der Anspruch auf einen Elementarholzbezug erlischt für den einzelnen Fall:“ a) „wenn das beschädigte oder zerstörte Objekt
  vor der ordnungsgemäßen Anzeige (§ 45 Abs. 1) wiederhergestellt worden ist oder“ b) „wenn bis zum Ende des Kalenderjahres, das auf das
  Jahr folgt, in dem das Elementarereignis eintrat, ein Anspruch nicht erhoben worden ist.“

## Geltungsbeginn

§§ 17, 45 und 46: Stichtage (Ereignisse) ab 22. Jänner 1983; § 11: ab 28. August 2008. Davor antwortet das Modell `none`. Ältere Fassungen
sind nicht verglichen.

## Rechtsprechung

Gesucht am 31. Dezember 2026 (RIS, nach Norm): zu § 45 und § 46 kein Treffer beim VwGH und beim LVwG. Zu § 11 drei Rechtssätze des VwGH;
alle gelesen, darunter VwGH 2006/07/0070 (27. September 2007, ECLI:AT:VWGH:2007:2006070070.X02: Vorausbezüge nach Abs 1 setzen einen
besonderen Bedarf, die Leistungsfähigkeit des Waldes und eine zumutbare Belastung voraus; nicht eigens gerechnet) und VwGH 2012/07/0127 (26. April 2013, ECLI:AT:VWGH:2013:2012070127.X02): »Die Anwendung des § 11 Abs 1a Stmk EinforstungsLG 1983 setzt
einen Antrag einer Partei auf ein Vorgehen nach dieser Bestimmung voraus, der die Grundlage für eine entsprechende bescheidmäßige Verfügung der
Behörde bildet.« Der Rechtssatz X03 (dieselbe Entscheidung) betrifft die Aufteilung des Erlöses aus Schadholz. Zu § 17 wurde nicht gesucht.

## Annahmen

* **Frist des § 45 Abs 1** (vier Wochen): Fällt das Ende auf einen freien Tag, ist offen, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt
  (`GrundverkehrFrist.antragsfrist`, samt dem Frühjahr 2020).
* **Empfänger:** Die Meldung geht an die Agrarbehörde und an den Verpflichteten. Das Modell führt für jeden den Tag, an dem er sie samt der
  beanspruchten Holzmenge hat. Maßgeblich ist der spätere Tag. Hat nur eine der beiden Stellen die Meldung, sagt der Text nicht, was das
  bewirkt: `offen` (außer eine ohnehin verspätete Meldung lässt den Anspruch erlöschen).
* **Erhoben (§ 46 Abs 1 lit b)** ist der Anspruch mit der Meldung des § 45 Abs 1, die auch die beanspruchte Holzmenge nennt (Lesart).
* **Ordnungsgemäße Anzeige (§ 46 Abs 1 lit a):** Ob eine verspätete Meldung noch eine ordnungsgemäße Anzeige ist, sagt der Text nicht.
  Wurde nach dem Melden wiederhergestellt, das Melden aber verspätet, ist die Folge `offen` (`erloschen46`).
* **Versäumte vier Wochen:** § 46 Abs 1 nennt das Versäumen der vier Wochen nicht als Erlöschensgrund. `erloschen46` gibt dann ohne
  Wiederherstellung `nein` (nach § 46 nicht erloschen); was das Versäumen sonst bewirkt, ist nicht geregelt und nicht gerechnet.
* **Ende an freien Tagen bei Verlustfristen** (§ 46 Abs 1 lit b, § 6 Abs 4): Der Text ordnet keine Verschiebung an; zwischen dem
  rechnerischen Ende und dem nächsten Werktag ist das Ergebnis `offen` (`stmkeinfgVerlustfrist`).
* Holzmengen sind in Hundertstel Festmeter (Rundholz).
* Ob für das Objekt nach der Regulierungsurkunde überhaupt ein Elementarholzbezug gebührt (§ 19 Abs 1), ist vorausgesetzt und nicht geprüft.

## Befunde

* **Zwei verschiedene Fristen.** Vier Wochen für die Meldung (§ 45 Abs 1), daneben das Erlöschen am Ende des Folgejahres (§ 46 Abs 1 lit b).
  Nur die zweite ordnet das Erlöschen an; die erste allein nicht (`versaeumte_vier_wochen_kein_erloeschen`).
* **Wer zuerst baut, verliert.** Ist vor der Meldung wiederhergestellt, erlischt der Anspruch für diesen Fall (`vor_meldung_gebaut`).
* **Bei Holzbau Deckel der tatsächlichen Gebühr, bei anderem Material Deckel des Höchstausmaßes.** § 45 Abs 9 nennt das Höchstausmaß, nicht
  die Abzüge; liegt die nötige Menge zwischen beiden, ist offen, ob die Abzüge gelten (`holzBeiErsatzmaterial`).

## Nicht modelliert

* § 45 Abs 2 bis 4 und 7 sowie Abs 10 und 11: Erhebung, Verfahren, Anweisung und Anhang, ohne Rechtsfolge mit Zahl.
* § 46 Abs 2: Übergangsregel für Ereignisse vor dem 22. Jänner 1983 (drei Jahre, längst abgelaufen).
* § 11 Abs 1 Satz 2 und 3 (ähnliche Fälle, Veräußerung), Abs 2 (in `StmkEinfG.Ablosung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 17, 45, 46 Steiermärkisches Einforstungs-Landesgesetz 1983: Elementarholz, Meldefrist, Erlöschen, Holzmengen, Vorausbezüge | `vor_meldung_gebaut`, `versaeumte_vier_wochen_kein_erloeschen`, `spaete_erhebung_erloschen`, `schadholz_ohne_antrag_nein`

namespace AustrianLawLean.StmkEinfG.Elementarholz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)

/-- Beginn der Fassung der §§ 17, 45 und 46. -/
def modellBeginnElementarholz : Datum := ⟨1983, 1, 22⟩

/-- Beginn der Fassung des § 11 (LGBl Nr 84/2008). -/
def modellBeginnVorausbezug : Datum := ⟨2008, 8, 28⟩

/-- Welcher Bau ist betroffen? § 45 Abs 1 unterscheidet das Heimgut von anderen, insbesondere abgelegenen Bauten. -/
inductive Bauort where
  /-- Baulichkeiten des Heimgutes selbst. -/
  | heimgut
  /-- Andere, insbesondere abgelegene Bauten. -/
  | andere
  deriving DecidableEq, Repr

/-- Beginn der Vierwochenfrist: das Ereignis (Heimgut) oder die Kenntnis vom Schaden (andere Bauten). -/
def fristBeginn (ort : Bauort) (ereignis kenntnis : Datum) : Datum :=
  match ort with
  | .heimgut => ereignis
  | .andere => kenntnis

/-- § 45 Abs 1: Meldung an die Agrarbehörde (`anBehoerde`) und an den Verpflichteten (`anVerpflichteten`), samt geschätzter Holzmenge, binnen
vier Wochen ab dem Ereignis (Baulichkeiten des Heimgutes) oder ab Kenntnis (andere Bauten). Haben beide die Meldung, zählt der spätere Tag;
hat nur einer von beiden oder keiner sie, `offen` (die Wirkung regelt das Gesetz nicht). Vor dem 22. Jänner 1983: `none`.
    @key p45@LST40013631/abs1/satz1
    @key p45@LST40013631/abs1/satz2
    @nicht-modelliert p45@LST40013631/abs2: Erhebung an Ort und Stelle
    @nicht-modelliert p45@LST40013631/abs3: Erhebung für die übrigen Bauten
    @nicht-modelliert p45@LST40013631/abs4: Entscheidung ohne Übereinkommen
    @nicht-modelliert p45@LST40013631/abs7: Anweisung des Holzes
    @nicht-modelliert p45@LST40013631/abs10: Anhang zur Regulierungsurkunde
    @nicht-modelliert p45@LST40013631/abs11: Anrechnung des Brennholzes (Ermessen, „kann“) -/
def meldungRechtzeitig (ort : Bauort) (ereignis kenntnis : Datum) (anBehoerde anVerpflichteten : Option Datum) : Option Wertung :=
  if Datum.le modellBeginnElementarholz ereignis then
    match anBehoerde, anVerpflichteten with
    | some b, some v =>
      let beginn := fristBeginn ort ereignis kenntnis
      some (antragsfrist beginn (Datum.plusTage beginn 28) (if Datum.lt b v then v else b))
    | _, _ => some .offen
  else none

/-- Verlustfrist ohne angeordnete Verschiebung: bis zum rechnerischen Ende wie `antragsfrist`; danach ist ein nur durch Verschiebung
rechtzeitiger Tag `offen`. -/
def stmkeinfgVerlustfrist (beginn ende tag : Datum) : Wertung :=
  match antragsfrist beginn ende tag with
  | .ja => if Datum.le tag ende then .ja else .offen
  | w => w

/-- § 46 Abs 1 lit b: Ist bis zum Ende des Kalenderjahres nach dem Ereignisjahr erhoben worden? -/
def erhebungRechtzeitig (ereignis meldung : Datum) : Wertung :=
  stmkeinfgVerlustfrist ereignis ⟨ereignis.jahr + 1, 12, 31⟩ meldung

/-- § 46 Abs 1: Ist der Anspruch für diesen Fall erloschen? `ja`: erloschen; `nein`: nach § 46 Abs 1 nicht; `offen`.
    `anBehoerde` und `anVerpflichteten` sind die Tage, an denen Agrarbehörde und Verpflichteter die Meldung haben (`none`: keine Meldung an
    diese Stelle), `wiederhergestellt` der Tag der Wiederherstellung (`none`: nicht wiederhergestellt), `stichtag` der Tag der Beurteilung.
    Nur an eine Stelle gemeldet: ob das eine ordnungsgemäße Anzeige und eine Erhebung ist, sagt der Text nicht (`offen`); sicher erloschen
    ist der Anspruch dann nur, wenn schon diese Meldung zu spät kam oder davor wiederhergestellt wurde.
    @key p46@LST40013632/abs1
    @nicht-modelliert p46@LST40013632/abs2: Übergangsregel für Ereignisse vor 1983 -/
def erloschen46 (ort : Bauort) (ereignis kenntnis : Datum) (anBehoerde anVerpflichteten wiederhergestellt : Option Datum)
    (stichtag : Datum) : Option Wertung :=
  if Datum.le modellBeginnElementarholz ereignis then
    match anBehoerde, anVerpflichteten with
    | none, none =>
      match wiederhergestellt with
      | some _ => some .ja
      | none =>
        match erhebungRechtzeitig ereignis stichtag with
        | .nein => some .ja
        | .ja => some .nein
        | .offen => some .offen
    | some b, some v =>
      let m := if Datum.lt b v then v else b
      match erhebungRechtzeitig ereignis m with
      | .nein => some .ja
      | e =>
        let vorher : Wertung :=
          match wiederhergestellt with
          | none => .nein
          | some w => if Datum.lt w m then .ja else if w == m then .offen else
              (match meldungRechtzeitig ort ereignis kenntnis anBehoerde anVerpflichteten with
               | some .ja => .nein
               | _ => .offen)
        match vorher, e with
        | .ja, _ => some .ja
        | .nein, .ja => some .nein
        | _, _ => some .offen
    | some m, none | none, some m =>
      if erhebungRechtzeitig ereignis m = .nein then some .ja
      else match wiederhergestellt with
      | some w => if Datum.lt w m then some .ja else some .offen
      | none =>
        match erhebungRechtzeitig ereignis stichtag with
        | .ja => some .nein
        | _ => some .offen
  else none

/-- Muster: Brand im Heimgut am 3. Juni 2026 (ein Mittwoch). -/
def musterEreignis : Datum := ⟨2026, 6, 3⟩

/-- Ist vor der an beide Stellen erfolgten Meldung wiederhergestellt, ist der Anspruch erloschen. -/
theorem vor_meldung_gebaut (ort : Bauort) (ereignis kenntnis m w : Datum) (s : Datum)
    (hs : Datum.le modellBeginnElementarholz ereignis = true) (h : Datum.lt w m = true) :
    erloschen46 ort ereignis kenntnis (some m) (some m) (some w) s = some .ja := by
  unfold erloschen46
  rw [ite_eq_left hs]
  cases he : erhebungRechtzeitig ereignis m <;> simp [h, he]

example : erloschen46 .heimgut musterEreignis musterEreignis (some ⟨2026, 6, 20⟩) (some ⟨2026, 6, 20⟩) (some ⟨2026, 6, 10⟩) ⟨2026, 7, 1⟩ = some .ja :=
  vor_meldung_gebaut _ _ _ _ _ _ (by decide) (by decide)

/-- Eine Erhebung nach dem Ende des Folgejahres (§ 46 Abs 1 lit b) lässt den Anspruch erlöschen. -/
theorem spaete_erhebung_erloschen (ort : Bauort) (ereignis kenntnis m : Datum) (w : Option Datum) (s : Datum)
    (hs : Datum.le modellBeginnElementarholz ereignis = true) (h : erhebungRechtzeitig ereignis m = .nein) :
    erloschen46 ort ereignis kenntnis (some m) (some m) w s = some .ja := by
  unfold erloschen46
  rw [ite_eq_left hs]
  simp [h]

example : erloschen46 .heimgut musterEreignis musterEreignis (some ⟨2028, 1, 4⟩) (some ⟨2028, 1, 4⟩) none ⟨2028, 1, 4⟩ = some .ja :=
  spaete_erhebung_erloschen _ _ _ _ _ _ (by decide) (by decide +kernel)

/-- Versäumte vier Wochen allein: Heimgutbrand am 3. Juni 2026, Meldung an beide Stellen am 2. Juli (einen Tag zu spät). Die Frist ist
versäumt, aber § 46 Abs 1 ordnet das Erlöschen nicht an; ohne Wiederherstellung gibt das Modell „nach § 46 nicht erloschen“, die Folge des
Versäumens ist nicht geregelt. -/
theorem versaeumte_vier_wochen_kein_erloeschen :
    meldungRechtzeitig .heimgut musterEreignis musterEreignis (some ⟨2026, 7, 1⟩) (some ⟨2026, 7, 1⟩) = some .ja ∧
    meldungRechtzeitig .heimgut musterEreignis musterEreignis (some ⟨2026, 7, 2⟩) (some ⟨2026, 7, 2⟩) = some .nein ∧
    erloschen46 .heimgut musterEreignis musterEreignis (some ⟨2026, 7, 2⟩) (some ⟨2026, 7, 2⟩) none ⟨2026, 7, 2⟩ = some .nein ∧
    erloschen46 .heimgut musterEreignis musterEreignis (some ⟨2026, 7, 2⟩) (some ⟨2026, 7, 2⟩) (some ⟨2026, 8, 1⟩) ⟨2026, 8, 1⟩ = some .offen := by
  decide +kernel

-- Ohne jede Meldung: gebaut = erloschen; sonst entscheidet das Ende des Folgejahres (31. Dezember 2022 ist ein Samstag).
example : erloschen46 .heimgut musterEreignis musterEreignis none none (some ⟨2026, 8, 1⟩) ⟨2026, 8, 1⟩ = some .ja ∧
    erloschen46 .heimgut musterEreignis musterEreignis none none none ⟨2026, 7, 2⟩ = some .nein ∧
    erloschen46 .heimgut musterEreignis musterEreignis none none none ⟨2028, 1, 10⟩ = some .ja ∧
    erloschen46 .heimgut ⟨2021, 6, 3⟩ ⟨2021, 6, 3⟩ none none none ⟨2023, 1, 2⟩ = some .offen := by decide +kernel

-- Beiden gemeldet, erst danach gebaut: rechtzeitig gemeldet bleibt der Anspruch; am Tag der Meldung selbst gebaut ist offen.
example : erloschen46 .heimgut musterEreignis musterEreignis (some ⟨2026, 6, 20⟩) (some ⟨2026, 6, 20⟩) (some ⟨2026, 8, 1⟩) ⟨2026, 8, 1⟩
      = some .nein ∧
    erloschen46 .heimgut musterEreignis musterEreignis (some ⟨2026, 6, 20⟩) (some ⟨2026, 6, 20⟩) (some ⟨2026, 6, 20⟩) ⟨2026, 8, 1⟩
      = some .offen := by decide +kernel

-- Nur einer Stelle gemeldet und am selben Tag gebaut: offen; vorher gebaut: erloschen.
example : erloschen46 .heimgut musterEreignis musterEreignis (some ⟨2026, 6, 20⟩) none (some ⟨2026, 6, 20⟩) ⟨2026, 8, 1⟩ = some .offen ∧
    erloschen46 .heimgut musterEreignis musterEreignis none (some ⟨2026, 6, 20⟩) (some ⟨2026, 6, 19⟩) ⟨2026, 8, 1⟩ = some .ja := by
  decide +kernel

/-- **Nur eine Stelle:** Wer nur der Agrarbehörde oder nur dem Verpflichteten meldet, erfährt aus dem Gesetz nicht, was das bewirkt. -/
theorem nur_eine_stelle_offen :
    meldungRechtzeitig .heimgut musterEreignis musterEreignis (some ⟨2026, 6, 4⟩) none = some .offen ∧
    meldungRechtzeitig .heimgut musterEreignis musterEreignis none (some ⟨2026, 6, 4⟩) = some .offen ∧
    meldungRechtzeitig .heimgut musterEreignis musterEreignis none none = some .offen ∧
    erloschen46 .heimgut musterEreignis musterEreignis (some ⟨2026, 6, 4⟩) none (some ⟨2026, 8, 1⟩) ⟨2026, 8, 1⟩ = some .offen ∧
    erloschen46 .heimgut musterEreignis musterEreignis none (some ⟨2026, 6, 4⟩) none ⟨2028, 6, 1⟩ = some .offen ∧
    erloschen46 .heimgut musterEreignis musterEreignis none (some ⟨2026, 6, 4⟩) none ⟨2026, 8, 1⟩ = some .nein ∧
    erloschen46 .heimgut musterEreignis musterEreignis (some ⟨2026, 8, 1⟩) none (some ⟨2026, 7, 1⟩) ⟨2026, 8, 1⟩ = some .ja ∧
    erloschen46 .heimgut musterEreignis musterEreignis (some ⟨2028, 1, 4⟩) none none ⟨2028, 1, 4⟩ = some .ja := by
  decide +kernel

/-- Der spätere der beiden Meldetage zählt: Behörde am 1. Juli, Verpflichteter am 2. Juli ist zu spät, und umgekehrt. Ist zwischen den beiden
Meldungen wiederhergestellt, ist vor der ordnungsgemäßen Anzeige gebaut worden. -/
theorem spaeterer_empfaenger_zaehlt :
    meldungRechtzeitig .heimgut musterEreignis musterEreignis (some ⟨2026, 7, 1⟩) (some ⟨2026, 7, 2⟩) = some .nein ∧
    meldungRechtzeitig .heimgut musterEreignis musterEreignis (some ⟨2026, 7, 2⟩) (some ⟨2026, 7, 1⟩) = some .nein ∧
    erloschen46 .heimgut musterEreignis musterEreignis (some ⟨2026, 6, 10⟩) (some ⟨2026, 6, 20⟩) (some ⟨2026, 6, 15⟩) ⟨2026, 7, 1⟩ = some .ja := by
  decide +kernel

/-- Bei abgelegenen Bauten läuft die Frist erst ab Kenntnis. -/
example : meldungRechtzeitig .andere musterEreignis ⟨2026, 9, 1⟩ (some ⟨2026, 9, 29⟩) (some ⟨2026, 9, 29⟩) = some .ja
    ∧ meldungRechtzeitig .heimgut musterEreignis ⟨2026, 9, 1⟩ (some ⟨2026, 9, 29⟩) (some ⟨2026, 9, 29⟩) = some .nein := by decide +kernel

/-- Ende der Vierwochenfrist an einem Samstag (Ereignis 6. Juni 2026, Ende 4. Juli): beide Verschiebungsregeln geben den Montag. -/
example : meldungRechtzeitig .heimgut ⟨2026, 6, 6⟩ ⟨2026, 6, 6⟩ (some ⟨2026, 7, 6⟩) (some ⟨2026, 7, 6⟩) = some .ja
    ∧ meldungRechtzeitig .heimgut ⟨2026, 6, 6⟩ ⟨2026, 6, 6⟩ (some ⟨2026, 7, 7⟩) (some ⟨2026, 7, 7⟩) = some .nein := by decide +kernel

/-- Folgejahr: Ereignis 2026, bis 31. Dezember 2027 (Freitag) erhoben ist rechtzeitig, am 3. Jänner 2028 nicht mehr. -/
example : erhebungRechtzeitig musterEreignis ⟨2027, 12, 31⟩ = .ja ∧ erhebungRechtzeitig musterEreignis ⟨2028, 1, 3⟩ = .nein := by
  decide +kernel

/-- Ereignis 2021: Der 31. Dezember 2022 ist ein Samstag; am 2. Jänner 2023 ist offen, ob noch rechtzeitig erhoben ist. -/
example : erhebungRechtzeitig ⟨2021, 6, 3⟩ ⟨2022, 12, 31⟩ = .ja ∧ erhebungRechtzeitig ⟨2021, 6, 3⟩ ⟨2023, 1, 2⟩ = .offen := by
  decide +kernel

/-- Vor dem 22. Jänner 1983 keine Antwort. -/
example : erloschen46 .heimgut ⟨1983, 1, 21⟩ ⟨1983, 1, 21⟩ none none none ⟨1983, 1, 21⟩ = none
    ∧ meldungRechtzeitig .heimgut ⟨1983, 1, 22⟩ ⟨1983, 1, 22⟩ (some ⟨1983, 1, 25⟩) (some ⟨1983, 1, 25⟩) = some .ja := by decide +kernel

/-! ## Holzmengen (§ 45 Abs 5, 6, 8, 9) -/

/-- § 45 Abs 5 und 6: die tatsächliche Gebühr (Höchstausmaß weniger Abzüge), in Hundertstel Festmeter. Die Abzüge (Teilschaden,
Regulierungsurkunde) sind Eingaben.
    @key p45@LST40013631/abs5/satz1
    @key p45@LST40013631/abs6/satz1
    @key p45@LST40013631/abs6/satz2
    @nicht-modelliert p45@LST40013631/abs5/satz2-3: Beweisregeln bei Streit
    @nicht-modelliert p45@LST40013631/abs6/satz3: Entgelt nach der Urkunde -/
def tatsaechlicheGebuehr (hoechstausmass abzuege : Nat) : Nat := hoechstausmass - abzuege

/-- § 45 Abs 8 Satz 1: Bei Wiederaufbau in der bisherigen Bauweise das verbaute Holz bis zur tatsächlichen Gebühr. Die geänderten
wirtschaftlichen Verhältnisse (Satz 2, ‚kann Rechnung getragen werden‘) sind nicht gerechnet.
    @key p45@LST40013631/abs8/satz1
    @nicht-modelliert p45@LST40013631/abs8/satz2: Ermessen der Behörde -/
def holzBeiBisherigerBauweise (verbaut gebuehr : Nat) : Nat := min verbaut gebuehr

/-- § 45 Abs 9 Satz 1: Bei anderem Material die Menge, die in Holz nötig gewesen wäre, „im Rahmen des Höchstausmaßes“. Liegt sie über der
tatsächlichen Gebühr, sagt Abs 9 nicht, ob die Abzüge des Abs 6 gelten: dann `none`.
    @key p45@LST40013631/abs9/satz1
    @nicht-modelliert p45@LST40013631/abs9/satz2: Verwertung des Holzes -/
def holzBeiErsatzmaterial (noetig hoechst gebuehr : Nat) : Option Nat :=
  if min noetig hoechst ≤ gebuehr then some (min noetig hoechst) else none

/-- § 45 Abs 12: Bei neuerlichem Schaden nicht mehr als die für die bauordnungsmäßige Wiederherstellung nötige Menge. Die Entschädigung für
feuerfeste Teile bis zum Höchstausmaß (Halbsatz 2) ist nicht gerechnet.
    @key p45@LST40013631/abs12 -/
def holzBeiNeuerlichemSchaden (beansprucht noetig : Nat) : Nat := min beansprucht noetig

/-- Holzbau nie über die Gebühr, auch nicht über das Verbaute. -/
theorem holzBau_gedeckelt (v g : Nat) : holzBeiBisherigerBauweise v g ≤ g ∧ holzBeiBisherigerBauweise v g ≤ v := by
  unfold holzBeiBisherigerBauweise; omega

example : holzBeiBisherigerBauweise 5000 4000 ≤ 4000 := (holzBau_gedeckelt 5000 4000).1

/-- Ersatzmaterial nie über das Höchstausmaß. -/
theorem stmkeinfg_ersatz_hoechstens (n h g k : Nat) (hk : holzBeiErsatzmaterial n h g = some k) : k ≤ h ∧ k ≤ n := by
  unfold holzBeiErsatzmaterial at hk
  split at hk
  · cases hk; omega
  · cases hk

example : holzBeiErsatzmaterial 3000 5000 4000 = some 3000 := by decide
example : holzBeiErsatzmaterial 6000 5000 5000 = some 5000 := by decide
/-- Nötig 45 fm, Höchstausmaß 50, Gebühr 40: offen. -/
example : holzBeiErsatzmaterial 4500 5000 4000 = none := by decide
example : (stmkeinfg_ersatz_hoechstens 3000 5000 4000 3000 (by decide)).1 = (by omega : 3000 ≤ 5000) := rfl
example : tatsaechlicheGebuehr 5000 1000 = 4000 ∧ holzBeiNeuerlichemSchaden 3000 2000 = 2000 := by decide

/-! ## Vorausbezüge (§§ 11 Abs 1 Satz 4, Abs 1a, Abs 3, § 17) -/

/-- § 11 Abs 1 Satz 4: In besonders berücksichtigungswürdigen Fällen Brennholz-Vorausbezug bis zu drei Jahren. `nein`: nach diesem Satz
nicht (über drei Jahre oder ohne besonderen Fall); andere Grundlagen (Regulierungsurkunde, Abs 1a) sind nicht geprüft. Sonst `offen`
(„kann“).
    @key p11@LST40013597/abs1/satz4 -/
def brennholzVorausbezug (stichtag : Datum) (besonders : Wertung) (monate : Nat) : Option Wertung :=
  if Datum.le modellBeginnVorausbezug stichtag then
    if 36 < monate ∨ besonders = .nein then some .nein else some .offen
  else none

/-- § 11 Abs 1a (Schadholz): Die Behörde „kann“ auf Antrag angemessene Vorausbezüge verfügen, wenn die Vorräte durch abiotische oder biotische
Schäden erheblich vermindert sind (`schadenErheblichVermindert`, samt dieser Ursache) und die künftige Deckung nicht gesichert ist. Ohne Antrag gibt es keine Verfügung (VwGH 2012/07/0127).
    @key p11@LST40013597/abs1/satz5 -/
def schadholzVorausbezug (stichtag : Datum) (antrag : Bool) (schadenErheblichVermindert deckungUngesichert : Wertung) : Option Wertung :=
  if Datum.le modellBeginnVorausbezug stichtag then
    if antrag = false ∨ schadenErheblichVermindert = .nein ∨ deckungUngesichert = .nein then some .nein else some .offen
  else none

/-- § 11 Abs 1a („auf Antrag einer Partei“): ohne Antrag keine Verfügung; so auch VwGH 26. April 2013, 2012/07/0127. -/
theorem schadholz_ohne_antrag_nein (s : Datum) (e d : Wertung) (hs : Datum.le modellBeginnVorausbezug s = true) :
    schadholzVorausbezug s false e d = some .nein := by
  unfold schadholzVorausbezug
  rw [ite_eq_left hs, ite_eq_left (Or.inl rfl)]

example : schadholzVorausbezug ⟨2026, 1, 1⟩ false .ja .ja = some .nein := schadholz_ohne_antrag_nein _ _ _ (by decide)
example : schadholzVorausbezug ⟨2026, 1, 1⟩ true .ja .ja = some .offen ∧ schadholzVorausbezug ⟨2026, 1, 1⟩ true .nein .ja = some .nein
    ∧ schadholzVorausbezug ⟨2026, 1, 1⟩ true .ja .nein = some .nein ∧ schadholzVorausbezug ⟨2008, 8, 27⟩ true .ja .ja = none := by decide
example : brennholzVorausbezug ⟨2026, 1, 1⟩ .ja 37 = some .nein ∧ brennholzVorausbezug ⟨2026, 1, 1⟩ .ja 36 = some .offen
    ∧ brennholzVorausbezug ⟨2026, 1, 1⟩ .offen 37 = some .nein ∧ brennholzVorausbezug ⟨2026, 1, 1⟩ .nein 12 = some .nein
    ∧ brennholzVorausbezug ⟨2008, 8, 27⟩ .ja 36 = none := by decide

/-- § 11 Abs 3: Reicht der Ertrag ohne Verschulden des Verpflichteten nicht, so müssen sich die Berechtigten einen verhältnismäßigen
Abzug gefallen lassen. Ergebnis: der Anteil einer Gebühr `g` an dem gedeckten Ertrag `ertrag`, wenn alle Gebühren zusammen `summe` sind.
`none`: die Teilung geht nicht auf (keine Rundung genannt), oder Abs 3 ordnet keinen Abzug an: der Mangel ist nicht festgestellt ohne
Verschulden des Verpflichteten, es ist anderes vereinbart oder bei dauernder Unzulänglichkeit wird der unbedeckte Teil abgelöst.
    @key p11@LST40013597/abs3 -/
def anteilBeiUnzulaenglichkeit (ohneVerschulden : Wertung) (andereVereinbarung abgeloest : Bool) (g summe ertrag : Nat) : Option Nat :=
  if summe = 0 then none
  else if ertrag < summe then
    (if ohneVerschulden = .ja ∧ andereVereinbarung = false ∧ abgeloest = false ∧ g * ertrag % summe = 0 then some (g * ertrag / summe) else none)
  else some g

example : anteilBeiUnzulaenglichkeit .ja false false 30 100 80 = some 24 ∧ anteilBeiUnzulaenglichkeit .nein false false 30 100 100 = some 30
    ∧ anteilBeiUnzulaenglichkeit .ja false false 30 100 99 = none ∧ anteilBeiUnzulaenglichkeit .nein false false 30 100 80 = none
    ∧ anteilBeiUnzulaenglichkeit .ja true false 30 100 80 = none ∧ anteilBeiUnzulaenglichkeit .ja false true 30 100 80 = none := by decide

/-- § 17 Satz 2: Außerordentlicher Vorausbezug von Nutzholz bis zu 20 Jahren nach erwiesener Notwendigkeit, für den normalen Wiederaufbau
oder, sofern kein Elementarholzanspruch besteht, für den nach einem Elementarereignis, „sofern nicht in den bestehenden
Regulierungsurkunden andere Bestimmungen getroffen sind“. Der Satz ist eine Vorgabe für die Neuregulierung, kein fertiger Anspruch: nie `ja`.
    @key p17@LST40013602/t1/satz2
    @nicht-modelliert p17@LST40013602/t1/satz1: Vorgabe für die Neuregulierung (je zehn Jahre Vor- und Nachbezug), nicht gerechnet; Satz 2 nur als Schranke -/
def ausserordentlicherBezug (stichtag : Datum) (urkundeAnders notwendig : Wertung) (elementar : Bool) (elementaranspruch : Wertung)
    (jahre : Nat) : Option Wertung :=
  if Datum.le modellBeginnElementarholz stichtag then
    if urkundeAnders ≠ .nein then some .offen
    else if notwendig = .nein ∨ 20 < jahre ∨ (elementar = true ∧ elementaranspruch = .ja) then some .nein
    else some .offen
  else none

example : ausserordentlicherBezug ⟨2026, 1, 1⟩ .nein .ja false .nein 21 = some .nein
    ∧ ausserordentlicherBezug ⟨2026, 1, 1⟩ .nein .ja false .nein 20 = some .offen
    ∧ ausserordentlicherBezug ⟨2026, 1, 1⟩ .nein .ja true .ja 10 = some .nein
    ∧ ausserordentlicherBezug ⟨2026, 1, 1⟩ .ja .ja true .ja 30 = some .offen := by decide

end AustrianLawLean.StmkEinfG.Elementarholz
