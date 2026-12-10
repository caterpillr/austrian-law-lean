import AustrianLawLean.AVG.Fristen

/-!
# Zustellung: Hinterlegung, Zustellnachweis, Zustellung ohne Nachweis (§§ 17, 21, 22, 26 ZustG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. ZustG § 17 (`NOR40096031`), § 21 (`NOR40096035`),
§ 22 (`NOR40148260`), § 26 (`NOR40096041`), § 35 (`NOR40211388`).

Zitate:
* **§ 17 Abs 1 ZustG:** „Kann das Dokument an der Abgabestelle nicht zugestellt werden und hat der
  Zusteller Grund zur Annahme, daß sich der Empfänger oder ein Vertreter im Sinne des § 13 Abs. 3
  regelmäßig an der Abgabestelle aufhält, so ist das Dokument im Falle der Zustellung durch den
  Zustelldienst bei seiner zuständigen Geschäftsstelle, in allen anderen Fällen aber beim zuständigen
  Gemeindeamt oder bei der Behörde, wenn sie sich in derselben Gemeinde befindet, zu hinterlegen.“
* **§ 17 Abs 2 ZustG:** „Von der Hinterlegung ist der Empfänger schriftlich zu verständigen. […] Sie hat
  den Ort der Hinterlegung zu bezeichnen, den Beginn und die Dauer der Abholfrist anzugeben sowie auf die
  Wirkung der Hinterlegung hinzuweisen.“
* **§ 17 Abs 3 ZustG:** „Das hinterlegte Dokument ist mindestens zwei Wochen zur Abholung
  bereitzuhalten. Der Lauf dieser Frist beginnt mit dem Tag, an dem das Dokument erstmals zur Abholung
  bereitgehalten wird. Hinterlegte Dokumente gelten mit dem ersten Tag dieser Frist als zugestellt. Sie
  gelten nicht als zugestellt, wenn sich ergibt, daß der Empfänger oder dessen Vertreter im Sinne des
  § 13 Abs. 3 wegen Abwesenheit von der Abgabestelle nicht rechtzeitig vom Zustellvorgang Kenntnis
  erlangen konnte, doch wird die Zustellung an dem der Rückkehr an die Abgabestelle folgenden Tag
  innerhalb der Abholfrist wirksam, an dem das hinterlegte Dokument behoben werden könnte.“
* **§ 17 Abs 4 ZustG:** „Die im Wege der Hinterlegung vorgenommene Zustellung ist auch dann gültig, wenn
  die im Abs. 2 genannte Verständigung beschädigt oder entfernt wurde.“
* **§ 21 ZustG:** „Dem Empfänger zu eigenen Handen zuzustellende Dokumente dürfen nicht an einen
  Ersatzempfänger zugestellt werden.“
* **§ 22 Abs 1 und 2 ZustG:** „Die Zustellung ist vom Zusteller auf dem Zustellnachweis (Zustellschein,
  Rückschein) zu beurkunden. (2) Der Übernehmer des Dokuments hat die Übernahme auf dem Zustellnachweis
  durch seine Unterschrift unter Beifügung des Datums und, wenn er nicht der Empfänger ist, seines
  Naheverhältnisses zu diesem zu bestätigen. […]“
* **§ 26 Abs 1 und 2 ZustG:** „Wurde die Zustellung ohne Zustellnachweis angeordnet, wird das Dokument
  zugestellt, indem es in die für die Abgabestelle bestimmte Abgabeeinrichtung (§ 17 Abs. 2) eingelegt
  oder an der Abgabestelle zurückgelassen wird. (2) Die Zustellung gilt als am dritten Werktag nach der
  Übergabe an das Zustellorgan bewirkt. Im Zweifel hat die Behörde die Tatsache und den Zeitpunkt der
  Zustellung von Amts wegen festzustellen. Die Zustellung wird nicht bewirkt, wenn sich ergibt, dass der
  Empfänger wegen Abwesenheit von der Abgabestelle nicht rechtzeitig vom Zustellvorgang Kenntnis erlangen
  konnte, doch wird die Zustellung mit dem der Rückkehr an die Abgabestelle folgenden Tag wirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "ZustG §17" --gericht Vwgh` (730 Treffer, die ersten zehn gelesen) und
`ris.py judikatur "ZustG §26" --gericht Vwgh` (nach „Werktag“ durchsucht).
* **VwGH Ra 2026/19/0315:** „Die in § 17 Abs. 2 ZustG genannte Verständigung des Empfängers von
  der Hinterlegung ist unabdingbare Voraussetzung einer Zustellung durch Hinterlegung gemäß § 17 Abs. 3
  ZustG […]. Eine Hinterlegung ohne schriftliche Verständigung oder auf Grund einer fehlerhaften
  Verständigung entfaltet keine Rechtswirkungen“ (ECLI:AT:VWGH:2026:RA2026190315.L02). Das Modell
  bildet das als Parameter `verstaendigungOk` (`hinterlegung_ohne_verstaendigung_wirkungslos`).
* **VwGH Ra 2015/21/0081:** Gegen eine Strafverfügung ist bei Zustellung durch Hinterlegung nicht
  die Zustellfiktion des § 26 Abs 2 ZustG maßgeblich, sondern der amtswegig zu ermittelnde Beginn der
  Frist zur Abholung nach § 17 Abs 3 Satz 1 bis 3; „es käme in diesem Fall nur auf den Beginn der
  Abholfrist an“ (ECLI:AT:VWGH:2015:RA2015210081.L02). Dass dem Empfänger die Sendung vorerst ohne sein
  Verschulden nicht ausgehändigt wurde, ändert daran nichts (dort nach E 2005/21/0344).
* **VwGH Ro 2026/15/0002 (zu § 98 BAO, nach dessen Wortlaut gleich gebaut):** Die Wirkung des
  § 17 Abs 3 Satz 3 wird nicht durch Abwesenheit schlechthin ausgeschlossen, „sondern nur durch eine
  solche Abwesenheit von der Abgabestelle […], die bewirkt, dass der Empfänger wegen seiner Abwesenheit
  von der Abgabestelle nicht rechtzeitig vom Zustellvorgang Kenntnis erlangen konnte“
  (ECLI:AT:VWGH:2026:RO2026150002.J01). Das Modell nimmt genau dies als Eingabe (`rueckkehr`).

## Befunde

* **Hinterlegt am Freitag, zugestellt am Freitag (`hinterlegung_beginnt_am_ersten_tag`):** Die
  Zustellung gilt mit dem ersten Tag der Abholfrist, nicht erst bei der Abholung. Wer das Schriftstück
  erst später holt, hat die Rechtsmittelfrist trotzdem schon laufen.
* **Ohne Verständigung keine Zustellung (`hinterlegung_ohne_verstaendigung_wirkungslos`).**
* **Wirkung nach der Abwesenheit (`rueckkehr_nie_frueher`):** Die Zustellung wird nie früher als am Tag
  nach der Rückkehr wirksam und nie vor dem Beginn der Abholfrist; ist die Abholfrist schon vorbei,
  bleibt es im Modell bei „nicht zugestellt“ (`abwesenheit_beispiele`).
* **Zustellung ohne Nachweis (`ohne_nachweis_wochentage`):** Am dritten Werktag nach der Übergabe; der
  Samstag zählt als Werktag (`werktagMoSa`, Lesart, offen, siehe Annahme 1). Ohne Feiertage: Übergabe
  am Montag, Dienstag oder Mittwoch gilt am Donnerstag, Freitag bzw. Samstag, am Donnerstag am Montag,
  am Freitag am Dienstag, am Samstag am Mittwoch, am Sonntag am Mittwoch. Übergabe am Freitag
  11. Dezember 2026 gilt am Dienstag 15. Dezember (Samstag 12. Dezember zählt mit).
* **Eigene Hände (`eigene_haende_kein_ersatzempfaenger`):** Kein Ersatzempfänger; bei der Zustellung ohne
  Nachweis (§ 26) gibt es keine Ersatzzustellung, das Modell sagt `none`.

**Annahmen:** (1) Werktag im Sinn des § 26 Abs 2 ist im Modell (`werktagMoSa`) jeder Tag außer Sonntag
und gesetzlichen Feiertagen; Samstag, Karfreitag und 24. Dezember (kein Sonntag) sind Werktage. Eine
VwGH-Entscheidung dazu fand sich nicht (`ris.py judikatur "ZustG §26" --gericht Vwgh` und eine Suche in den
Entscheidungstexten nach „Samstag“ und „Werktag“). Für die Lesart spricht die Systematik: § 35 Abs 6 ZustG
(Zustellung durch elektronische Verständigung, NOR40211388) bestimmt ausdrücklich „Die Zustellung gilt als
am ersten Werktag nach der Versendung der ersten elektronischen Verständigung bewirkt, wobei Samstage nicht
als Werktage gelten.“; § 26 Abs 2 enthält diesen Zusatz nicht (Gegenschluss, kein Beleg der Rechtsprechung).
Dagegen rechnet das BVwG in W218 2289675-1 (17. 7. 2024, Zustellung ohne Nachweis, Übergabe Freitag
15. Dezember 2023) „unter Ausklammerung des Wochenendes“ mit dem 20. Dezember 2023, also ohne Samstag. Die
Frage bleibt offen; `zustellungOhneNachweis` nimmt den Werktagsbegriff als Parameter.
Issue #5, teilweise (Stand 9. 12. 2026), nur Wegweiser, keine bindende Entscheidung: (a) Die Wendung
„wobei Samstage nicht als Werktage gelten“ in § 35 Abs 6 ZustG stammt aus BGBl. I Nr. 40/2017
(Art 2 Z 13, in Kraft ab 13. 4. 2017, RIS NOR40192234; vorher stand dort „am ersten Werktag“ ohne diesen
Zusatz); § 26 Abs 2 blieb dabei unverändert („am dritten Werktag“, so schon in § 26 idF BGBl. I Nr. 10/2004,
NOR40050292). Der Gesetzgeber hat den Ausschluss also dort ausdrücklich geschrieben, wo er ihn wollte
(Gegenschluss, kein Beleg). (b) Die ErläutRV 252 BlgNR XXII. GP (zu BGBl. I Nr. 10/2004) stellen die
Neufassung des § 26 gegenüber der alten Fassung und sagen zum Samstag nichts. (c) VwGH: im RIS findet sich
kein Rechtssatz, der den Samstag bei § 26 Abs 2 behandelt (Volltextabfrage, Suchwort „Samstag“ mit
Norm „ZustG“: nur 2012/11/0106 und 2006/01/0537, beide ohne Aussage dazu; VwGH 2007/16/0207 und
2007/16/0175 betreffen nur die Vermutung). (d) Verwaltungsgerichte, nicht bindend: BVwG W207 2344205-1
(1. 9. 2026, Übergabe Mittwoch 4. 3. 2026, ohne Zustellnachweis) nimmt „am 09.03.2026“ (Montag), also
ohne den Samstag 7. 3.; ebenso BVwG W218 2289675-1 (oben). LVwG Wien VGW-031/068/4238/2024 (4. 10. 2024)
rechnet bei Übergabe am Donnerstag 27. 4. 2023 mit Freitag 28. 4. als erstem und Mittwoch 3. 5. 2023 als
drittem Werktag (1. 5. Feiertag) und begründet den Ausschluss des Samstags mit „gemäß § 35
Abs. 6 Zustellgesetz“, was nach dem Wortlaut nur für § 35 gilt (Analogie des Gerichts).
(2) Der Tag, an dem das hinterlegte Dokument behoben werden könnte, ist im
Modell der erste Tag nach der Rückkehr, der kein Samstag, Sonntag oder freier Tag des Kalenders ist
(Annahme). (3) Liegt die Rückkehr nach dem Ende der Abholfrist, wird im Modell nicht zugestellt;
§ 17 Abs 3 Satz 4 sagt nur, die Zustellung werde am Tag nach der Rückkehr wirksam, „innerhalb der
Abholfrist“, an dem das Dokument behoben werden könnte; fällt dieser Tag nach dem Ende der Abholfrist,
lässt das Modell nicht zustellen (Anwendung).
Issue #7, teilweise (Stand 9. 12. 2026): Ob ein Feiertag, Samstag oder Sonntag am Ende der zweiwöchigen
Abholfrist diese hinausschiebt, ist offen. Gelesen (RIS): (a) Der Wortlaut des § 17 Abs 3 ZustG
(dem Inhalt nach gleich seit BGBl. Nr. 200/1982, Fassung RIS NOR12060678 bis 31. 12. 2007, dort
„Sendung“ statt „Dokument“) und das ganze
ZustG enthalten keine Regel zum Fristende an Samstag, Sonntag oder Feiertag; ein Verweis auf § 33 AVG
steht nicht darin.
(b) VwGH 28. 11. 1996, 96/11/0143 (RIS JWR_1996110143_19961128X02): Für die Zustellung nach § 17 Abs 3
vierter Satz „kommt es nicht darauf an, ob die Sendung nach Ende der Abholfrist noch abholbar ist, sondern
nur darauf, wann die Abholfrist, welche sich nach dem Beginn der Abholbarkeit der Sendung richtet und
welche in der Hinterlegungsanzeige aufzuscheinen hat […], endet“; das Ende zählt also, die Entscheidung
sagt aber nichts zu Wochenende oder Feiertag. (c) VwGH Ra 2021/02/0091 (15. 6. 2021, RS
JWR_2021020091_20210615L02) und Ro 2019/03/0027 (1. 9. 2021) behandeln ein Wochenende nur innerhalb der Abholfrist
(Rechtzeitigkeit), nicht an ihrem Ende. (d) Die Volltextabfragen der OGD-API (VwGH, VfGH, OGH:
„Abholfrist“ mit „Feiertag“, „Sonntag“, „Samstag“, „nächsten Werktag“, „Ende der Abholfrist“) fanden
keine Entscheidung, die § 33 Abs 2 AVG auf die Abholfrist anwendet; die Verwaltungsgerichte (BVwG, LVwG)
zitieren § 33 AVG nur für Rechtsmittelfristen. Die Materialien zur Fassung von 1982 (RV 162 BlgNR XV. GP)
wurden hier nicht gelesen (nicht abrufbar). Das Modell bleibt bei der Lesart ohne Verschiebung.

## Nicht modelliert

* Ersatzzustellung (§§ 13 bis 16), Zustellung durch Organe der Behörde, an Vertreter und
  elektronische Zustellung (§§ 28 ff.), Verweigerung der Annahme (§ 20), Zustellmängel und Heilung (§ 7),
  die Zustellung an Bevollmächtigte, Ort und Zeit der Zustellung (§ 12), Prüfung, ob der Zusteller „Grund
  zur Annahme“ regelmäßigen Aufenthalts hatte (§ 17 Abs 1), die Abgabestelle.
* Dass der Zusteller seine Beurkundung im Zustellnachweis (§ 22 Abs 1) falsch führen kann (Gegenbeweis).
  Die Zustellung mit Nachweis ist hier auf das beurkundete Datum der Übernahme reduziert (Anwendung von
  § 22 Abs 2).
* Abs 4 (beschädigte oder entfernte Verständigung): Das Modell nimmt die Verständigung als richtig an;
  die Beweisfrage, ob sie überhaupt eingelegt wurde, bleibt offen (VwGH Ra 2025/02/0065).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ZustG.Zustellung

open AustrianLawLean.AVG.Fristen

/-- Ergebnis einer Zustellung. „Nicht zugestellt“ heißt nicht „zugestellt zu einem späteren Zeitpunkt“. -/
inductive Zustellung where
  /-- Zugestellt am genannten Tag. -/
  | zugestellt (tag : Tag)
  /-- Nicht zugestellt (die Zustellung ist, soweit das Modell reicht, neu zu versuchen). -/
  | nichtZugestellt
  deriving DecidableEq, Repr

/-- Die Zustellung durch Hinterlegung (§ 17 ZustG). -/
structure Hinterlegung where
  /-- Erster Tag, an dem das Dokument zur Abholung bereitgehalten wird (Beginn der Abholfrist, Abs 3). -/
  beginn : Tag
  /-- Ordnungsgemäße schriftliche Verständigung nach Abs 2 (nach der Rechtsprechung Voraussetzung). -/
  verstaendigungOk : Bool := true
  /-- Dauer der Abholfrist in Tagen (mindestens zwei Wochen, Abs 3 Satz 1). -/
  abholfristTage : Nat := 14
  /-- Abwesenheit von der Abgabestelle, aufgrund derer der Empfänger nicht rechtzeitig Kenntnis
      erlangen konnte (Abs 3 Satz 4): der Tag der Rückkehr an die Abgabestelle. -/
  rueckkehr : Option Tag := none
  deriving Repr

/-- Letzter Tag der Abholfrist: Der Lauf beginnt mit dem Tag, an dem das Dokument erstmals bereitgehalten
    wird (§ 17 Abs 3 Satz 2); dieser Tag zählt also mit, die zwei Wochen enden am 14. Tag. Ob das Ende
    wegen eines Feiertags nach § 33 Abs 2 AVG hinausgeschoben wird (bei Hinterlegung am Freitag
    18. Dezember 2026: Freitag 1. Jänner 2027, Montag 4. Jänner), ist nicht entschieden; eine
    Rechtsprechungsstelle dazu fand die Abfrage `ris.py judikatur "ZustG §17" --gericht Vwgh` nicht. Das
    Modell verschiebt nicht (offen, Issue #7, teilweise: siehe Kopf, Annahme (3)). Das Ende dient nur
    als Obergrenze für den Tag nach einer Rückkehr; wer die Verschiebung annimmt, setzt `abholfristTage`
    entsprechend höher (`abholfrist_ende_lesarten`). -/
def Hinterlegung.abholfristEnde (h : Hinterlegung) : Tag := h.beginn + h.abholfristTage - 1

/-- § 17 Abs 3 ZustG: Tag, an dem die Zustellung durch Hinterlegung wirksam wird. Ohne ordnungsgemäße
    Verständigung keine Zustellung (Rechtsprechung zu Abs 2). Sonst gilt das Dokument mit dem ersten Tag
    der Abholfrist als zugestellt; ist der Empfänger abwesend und konnte nicht rechtzeitig Kenntnis
    erlangen, wird die Zustellung an dem der Rückkehr folgenden Tag innerhalb der Abholfrist wirksam, an
    dem das Dokument behoben werden könnte (im Modell: kein freier Tag des Kalenders). -/
def zustellungHinterlegung (k : Kalender) (h : Hinterlegung) : Zustellung :=
  if h.verstaendigungOk = false then .nichtZugestellt
  else match h.rueckkehr with
    | none => .zugestellt h.beginn
    | some r =>
      let t := verschiebe k maxVerschiebung (max h.beginn (r + 1))
      if t ≤ h.abholfristEnde then .zugestellt t else .nichtZugestellt

/-- Befund (§ 17 Abs 3 Satz 3): Ohne Abwesenheit gilt die Zustellung mit dem ersten Tag der Abholfrist,
    gleich wann das Dokument behoben wird. -/
theorem hinterlegung_beginnt_am_ersten_tag (k : Kalender) (b : Tag) (n : Nat) :
    zustellungHinterlegung k { beginn := b, abholfristTage := n } = .zugestellt b := by
  simp [zustellungHinterlegung]

/-- Befund (Rechtsprechung zu § 17 Abs 2): Ohne ordnungsgemäße Verständigung entfaltet die Hinterlegung
    keine Wirkung. -/
theorem hinterlegung_ohne_verstaendigung_wirkungslos (k : Kalender) (h : Hinterlegung)
    (hv : h.verstaendigungOk = false) : zustellungHinterlegung k h = .nichtZugestellt := by
  simp [zustellungHinterlegung, hv]

/-- Befund: Auch nach einer Abwesenheit wirkt die Zustellung nie vor dem Beginn der Abholfrist und nie vor
    dem Tag nach der Rückkehr. -/
theorem rueckkehr_nie_frueher (k : Kalender) (h : Hinterlegung) (r t : Tag)
    (hr : h.rueckkehr = some r) (hz : zustellungHinterlegung k h = .zugestellt t) :
    h.beginn ≤ t ∧ r + 1 ≤ t := by
  have hb := verschiebe_nie_frueher k maxVerschiebung (max h.beginn (r + 1))
  unfold zustellungHinterlegung at hz
  simp only [hr] at hz
  split at hz
  · cases hz
  · split at hz
    · simp only [Zustellung.zugestellt.injEq] at hz
      subst hz
      exact Nat.max_le.mp hb
    · cases hz

set_option maxRecDepth 20000 in
/-- Beispiele: Hinterlegung am Freitag 18. Dezember 2026 (Abholfrist bis 31. Dezember). Ohne Abwesenheit
    zugestellt am 18. Dezember. Rückkehr am Dienstag 22. Dezember: zugestellt am Mittwoch 23. Dezember.
    Rückkehr am Donnerstag 24. Dezember (freier Tag): erster behebbarer Tag ist der Montag 28. Dezember.
    Rückkehr am Samstag 2. Jänner 2027, also nach der Abholfrist: nicht zugestellt. Ohne Verständigung nie. -/
theorem abwesenheit_beispiele :
    let b := tagNr 2026 12 18
    zustellungHinterlegung kalender2026 { beginn := b } = .zugestellt b ∧
    zustellungHinterlegung kalender2026 { beginn := b, rueckkehr := some (tagNr 2026 12 22) }
      = .zugestellt (tagNr 2026 12 23) ∧
    zustellungHinterlegung kalender2026 { beginn := b, rueckkehr := some (tagNr 2026 12 24) }
      = .zugestellt (tagNr 2026 12 28) ∧
    zustellungHinterlegung kalender2026 { beginn := b, rueckkehr := some (tagNr 2027 1 2) }
      = .nichtZugestellt ∧
    zustellungHinterlegung kalender2026 { beginn := b, verstaendigungOk := false }
      = .nichtZugestellt := by
  decide

set_option maxRecDepth 20000 in
/-- Issue #7, Lesarten: Hinterlegung am Freitag 18. Dezember 2026. Ohne Verschiebung (14 Tage) endet die
    Abholfrist am Donnerstag 31. Dezember; mit Verschiebung nach § 33 Abs 2 AVG (Freitag 1. Jänner Feiertag,
    Wochenende) am Montag 4. Jänner 2027, also 18 Tage in der Zählung des Modells. Rückkehr am Mittwoch
    30. Dezember: in beiden Lesarten zugestellt am Donnerstag 31. Dezember. Rückkehr am Donnerstag
    31. Dezember: erster behebbarer Tag ist der Montag 4. Jänner; das ist nur in der Lesart mit Verschiebung
    noch innerhalb der Abholfrist. Das Modell nimmt die erste Lesart (Standard) und rechnet die zweite nur
    zum Vergleich. -/
theorem abholfrist_ende_lesarten :
    let b := tagNr 2026 12 18
    (Hinterlegung.abholfristEnde { beginn := b } = tagNr 2026 12 31) ∧
    (Hinterlegung.abholfristEnde { beginn := b, abholfristTage := 18 } = tagNr 2027 1 4) ∧
    zustellungHinterlegung kalender2026 { beginn := b, rueckkehr := some (tagNr 2026 12 30) }
      = .zugestellt (tagNr 2026 12 31) ∧
    zustellungHinterlegung kalender2026 { beginn := b, rueckkehr := some (tagNr 2026 12 31) }
      = .nichtZugestellt ∧
    zustellungHinterlegung kalender2026
      { beginn := b, abholfristTage := 18, rueckkehr := some (tagNr 2026 12 31) }
      = .zugestellt (tagNr 2027 1 4) := by
  decide

/-! ## Zustellung ohne Zustellnachweis (§ 26 ZustG) -/

/-- Der `n`-te Werktag nach dem Tag `t` (Zählung ab dem Folgetag); `f` ist nur eine Obergrenze für die
    Zahl der geprüften Tage. -/
def werktagNach (werktag : Tag → Bool) : Nat → Nat → Tag → Tag
  | 0, _, t => t
  | _ + 1, 0, t => t
  | f + 1, n + 1, t => werktagNach werktag f (if werktag (t + 1) then n else n + 1) (t + 1)

/-- § 26 Abs 2 Satz 1 ZustG: Die Zustellung gilt als am dritten Werktag nach der Übergabe an das
    Zustellorgan bewirkt. Wegen Abwesenheit ohne rechtzeitige Kenntnis (Satz 3) wird sie mit dem der
    Rückkehr folgenden Tag wirksam, nie früher. -/
def zustellungOhneNachweis (werktag : Tag → Bool) (uebergabe : Tag) (rueckkehr : Option Tag := none) :
    Zustellung :=
  let t := werktagNach werktag 60 3 uebergabe
  match rueckkehr with
  | none => .zugestellt t
  | some r => .zugestellt (max t (r + 1))

/-- Befund (§ 26 Abs 2): Die Zustellung gilt nie vor der Übergabe. -/
theorem ohne_nachweis_nie_vor_uebergabe (w : Tag → Bool) (u : Tag) (t : Tag)
    (h : zustellungOhneNachweis w u = .zugestellt t) : u ≤ t := by
  have key : ∀ (f n x : Nat), x ≤ werktagNach w f n x := by
    intro f
    induction f with
    | zero => intro n x; cases n <;> simp [werktagNach]
    | succ f ih =>
      intro n x
      cases n with
      | zero => simp [werktagNach]
      | succ n =>
        simp only [werktagNach]
        have := ih (if w (x + 1) = true then n else n + 1) (x + 1)
        omega
  simp only [zustellungOhneNachweis, Zustellung.zugestellt.injEq] at h
  have := key 60 3 u
  rw [← h]
  exact this

/-- Befund: Wenn Montag bis Freitag Werktage sind (keine Feiertage), liegt die Zustellung ohne Nachweis
    bei Übergabe am Montag, Dienstag, Mittwoch oder Sonntag drei Tage, am Donnerstag, Freitag oder Samstag
    vier Tage nach der Übergabe. Wochentage 0 bis 6 sind Montag bis Sonntag. -/
theorem ohne_nachweis_wochentage :
    ∀ t : Nat, t < 7 → zustellungOhneNachweis (werktagMoSa {}) t =
      .zugestellt (t + (if wtNr t ≤ 2 ∨ wtNr t = 6 then 3 else 4)) := by
  decide

set_option maxRecDepth 20000 in
/-- Beispiel: Die Strafverfügung wird am Freitag 11. Dezember 2026 der Post übergeben (ohne Nachweis):
    Samstag 12. Dezember (1.), Montag 14. (2.), Dienstag 15. Dezember (3. Werktag): zugestellt am 15. Dezember.
    Bei Abwesenheit bis zum 19. Dezember wirkt sie am 20. Dezember. Rund um Weihnachten: Übergabe am
    Montag 21. Dezember: Dienstag 22., Mittwoch 23., Donnerstag 24. Dezember (Werktag): zugestellt
    am 24. Dezember; Übergabe am Dienstag 22. Dezember: 23., 24. und (Freitag 25. Dezember Feiertag,
    Samstag 26. Dezember Feiertag) Montag 28. Dezember. -/
example :
    zustellungOhneNachweis (werktagMoSa kalender2026) (tagNr 2026 12 11) = .zugestellt (tagNr 2026 12 15) ∧
    zustellungOhneNachweis (werktagMoSa kalender2026) (tagNr 2026 12 11) (some (tagNr 2026 12 19))
      = .zugestellt (tagNr 2026 12 20) ∧
    zustellungOhneNachweis (werktagMoSa kalender2026) (tagNr 2026 12 21) = .zugestellt (tagNr 2026 12 24) ∧
    zustellungOhneNachweis (werktagMoSa kalender2026) (tagNr 2026 12 22) = .zugestellt (tagNr 2026 12 28) ∧
    zustellungOhneNachweis (werktagMoSa kalender2026) (tagNr 2026 4 1) = .zugestellt (tagNr 2026 4 4) ∧
    zustellungOhneNachweis (werktagMoSa {}) (tagNr 2026 12 11) = .zugestellt (tagNr 2026 12 15) := by
  decide

/-- Gegenlesart zu `werktagMoSa` (Issue #5, offen): Samstag zählt nicht als Werktag, wie es die Verwaltungsgerichte
    (BVwG W207 2344205-1, W218 2289675-1; nicht bindend) rechnen. Übergabe Freitag 11. Dezember 2026: Montag 14.,
    Dienstag 15., Mittwoch 16. Dezember (statt Dienstag 15.); Übergabe Mittwoch 4. März 2026: Montag 9. März
    (statt Samstag 7. März). Beide Lesarten gehen an Tagen ohne Samstag im Lauf gleich aus (Montag 2. November
    2026 gilt beidemal am Donnerstag 5. November). -/
example :
    zustellungOhneNachweis (fun t => werktagMoSa {} t && decide (wtNr t ≠ 5)) (tagNr 2026 12 11) =
      .zugestellt (tagNr 2026 12 16) ∧
    zustellungOhneNachweis (werktagMoSa {}) (tagNr 2026 12 11) = .zugestellt (tagNr 2026 12 15) ∧
    zustellungOhneNachweis (fun t => werktagMoSa {} t && decide (wtNr t ≠ 5)) (tagNr 2026 3 4) =
      .zugestellt (tagNr 2026 3 9) ∧
    zustellungOhneNachweis (werktagMoSa {}) (tagNr 2026 3 4) = .zugestellt (tagNr 2026 3 7) ∧
    zustellungOhneNachweis (fun t => werktagMoSa {} t && decide (wtNr t ≠ 5)) (tagNr 2026 11 2) =
      zustellungOhneNachweis (werktagMoSa {}) (tagNr 2026 11 2) := by
  decide

/-! ## Zustellung mit Zustellnachweis, zu eigenen Handen (§§ 21, 22 ZustG) -/

/-- Die Art der Zustellung. -/
inductive Art where
  /-- Ohne Zustellnachweis (§ 26). -/
  | ohneNachweis
  /-- Mit Zustellnachweis (Rückschein, § 22). -/
  | mitNachweis
  /-- Zu eigenen Handen (§ 21). -/
  | eigeneHaende
  deriving DecidableEq, Repr

/-- § 22 Abs 2 ZustG in Anwendung: Die Zustellung mit Zustellnachweis gilt im Modell an dem Tag als
    bewirkt, den der Übernehmer auf dem Zustellnachweis als Datum der Übernahme bestätigt hat. Ohne
    beurkundete Übernahme ist (hier) nicht zugestellt. -/
def zustellungMitNachweis (beurkundeteUebernahme : Option Tag) : Zustellung :=
  match beurkundeteUebernahme with
  | some t => .zugestellt t
  | none => .nichtZugestellt

/-- § 21 ZustG: Dokumente, die zu eigenen Handen zuzustellen sind, dürfen nicht an einen Ersatzempfänger
    zugestellt werden. Bei der Zustellung mit Nachweis ist ein Ersatzempfänger im Rahmen der §§ 13 bis 16
    (nicht modelliert) zulässig. Die Zustellung ohne Nachweis (§ 26) kennt keine Ersatzzustellung nach
    § 16: das Dokument wird in die Abgabeeinrichtung eingelegt oder zurückgelassen; das Modell
    antwortet dort `none` (nicht anwendbar). -/
def ersatzempfaengerZulaessig : Art → Option Bool
  | .eigeneHaende => some false
  | .mitNachweis => some true
  | .ohneNachweis => none

/-- Befund (§ 21): Zu eigenen Handen kein Ersatzempfänger; bei der Zustellung mit Nachweis (im Modell)
    schon; bei der Zustellung ohne Nachweis gibt es keinen Ersatzempfänger (`none`). -/
theorem eigene_haende_kein_ersatzempfaenger :
    ersatzempfaengerZulaessig .eigeneHaende = some false ∧
    ersatzempfaengerZulaessig .mitNachweis = some true ∧
    ersatzempfaengerZulaessig .ohneNachweis = none := by
  decide

/-- Beispiele für beide Ausgänge der Zustellung mit Nachweis. -/
example :
    zustellungMitNachweis (some (tagNr 2026 12 18)) = .zugestellt (tagNr 2026 12 18) ∧
    zustellungMitNachweis none = .nichtZugestellt := by
  decide

end AustrianLawLean.ZustG.Zustellung
