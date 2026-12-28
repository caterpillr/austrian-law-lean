import AustrianLawLean.KOVG.Fassungen
import AustrianLawLean.KOVG.Frist
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Heilfürsorge für Kriegsbeschädigte (§§ 23, 24, 26, 27, 31 und 60 KOVG 1957)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 23 (`NOR12113132`), § 24 (`NOR40019703`),
§ 26 (`NOR40210394`), § 27 (`NOR40035572`), § 31 (`NOR40035575`), § 60 (`NOR12094354`).

## Geltungsbeginn

Die Regeln dieses Moduls sind die der heutigen Fassungen: § 23 seit 1. 1. 1998, § 24 seit 1. 1. 2002, § 26 seit 1. 1. 2020, §§ 27 und 31 seit 1. 1. 2003,
§ 60 seit 1. 7. 1980. Für einen Stichtag davor antworten
die Funktionen auf `…Am` mit `none` (`KOVG.Fassungen.gilt`); die übrigen Funktionen prüfen keinen Tag.

Zitate:
* **§ 23 Abs 3 KOVG:** „Erwerbsunfähige (§ 9 Abs. 2) haben Anspruch auf unentgeltliche Heilfürsorge bei jeder
  Gesundheitsstörung. Den gleichen Anspruch haben auch die übrigen Schwerbeschädigten, wenn sie eine Zusatzrente (§ 12) beziehen
  und weder der gesetzlichen Krankenversicherung unterliegen noch Anspruch auf Unfallheilbehandlung gegen den Träger der
  gesetzlichen Unfallversicherung haben.“
* **§ 26 Abs 1 Satz 1 KOVG:** „Ist der Beschädigte in der gesetzlichen Krankenversicherung versichert, so hat er bei einer auf
  eine Dienstbeschädigung zurückzuführenden Erkrankung Anspruch auf die Leistungen der Krankenversicherung mit der
  Einschränkung, daß die Dauer der Leistungspflicht des Trägers der Krankenversicherung hinsichtlich des Krankengeldes und der
  Anstaltspflege mit 26 Wochen begrenzt wird.“
* **§ 26 Abs 3 KOVG:** „Der Anspruch auf Krankengeld ist von Beschädigten, die in der gesetzlichen Krankenversicherung
  pflichtversichert oder freiwillig versichert sind, nach Ablauf der Leistungspflicht des Trägers der Krankenversicherung bei
  sonstigem Ausschluß für die rückliegende Zeit binnen sechs Wochen geltend zu machen.“
* **§ 27 Abs 2 KOVG:** „Sind dem Beschädigten Kosten einer Heilfürsorge ohne Inanspruchnahme des Trägers der
  Krankenversicherung oder des Bundesamtes für Soziales und Behindertenwesen erwachsen, so sind ihm diese Kosten unter der
  Voraussetzung, daß die Inanspruchnahme des Trägers der Krankenversicherung oder des Bundesamts für Soziales und
  Behindertenwesen aus zwingenden Gründen nicht möglich gewesen ist, in der Höhe zu ersetzen, die der Bund nach § 31 zu tragen
  gehabt hätte.“

## Lesarten

* **§ 9 Abs 2** (Schwerbeschädigte, Erwerbsunfähige) ist als Eingabe `Grad` geführt.
* **§ 27 Abs 2 und § 60:** ersetzt wird höchstens der Betrag, den der Bund getragen hätte, und nie mehr als die eigenen Kosten
  („diese Kosten“).
* **§ 26 Abs 3:** Die sechs Wochen sind 42 Tage ab dem Tag nach dem Ende der Leistungspflicht. Ob ein Ende auf einem freien Tag
  rückt (§ 33 Abs 2 AVG), sagt das KOVG nicht: Eine Meldung nach dem 42. Tag bis zum folgenden Werktag lässt das Modell offen.

## Rechtsprechung

Abfrage Justiz, VwGH (je Paragraph) und VfGH (§§ 26, 28, 29) nach der Norm ‚KOVG‘, 28. 12. 2026, RIS-Webseite.

* **VwGH 8. 10. 1986, 84/09/0093** (ECLI:AT:VWGH:1986:1984090093.X01): »Die Auffassung, dass der Anspruch eines in einer gesetzlichen Krankenversicherung versicherten erwerbsunfähigen Kriegsbeschädigten auf unentgeltliche Heilfürsorge nicht über die aus dem Sozialversicherungsverhältnis gegen den Träger der Krankenversicherung zustehenden Ansprüche hinausgeht, findet in den Bestimmungen der §§ 23 Abs 3, 24 Abs 1 und 26 Abs 2 KOVG keine Deckung.« **Rechtsprechungssatz** `vwgh_84_09_0093`. Nach dem zweiten Rechtssatz (X02) ist auch der Kassentarif nicht maßgebend.
* **VwGH 12. 12. 1984, 83/09/0196** (ECLI:AT:VWGH:1984:1983090196.X01): »Ein nach Durchführung der Heilfürsorge gestellter Antrag auf Bewilligung derselben muß zwingende Gründe der Verhinderung an der rechtzeitigen Antragstellung dartun. Nichtzumutbarkeit ist kein zwingender Grund.« **Rechtsprechungssatz** `vwgh_83_09_0196`.
* **VwGH 17. 9. 1976, 1100/76** (ECLI:AT:VWGH:1976:1976001100.X01): Ersatz nach § 27 auch für eine Behandlung, die nicht im Leistungskatalog der Gebietskrankenkasse steht (hier: Akupunktur).
* **VwGH 29. 10. 1997, 96/09/0059** (ECLI:AT:VWGH:1997:1996090059.X01): § 27 Abs 1 schließt alternative Behandlungsmethoden nicht aus.
* **VwGH 1. 3. 1989, 88/09/0141** (ECLI:AT:VWGH:1989:1988090141.X01): Eine Kneippkur mit Massagen und Gymnastik in einer Anstalt, die vorwiegend der Rehabilitation dient, ist bei medizinischer Zielführung erweiterte Heilbehandlung.
* **VwGH 21. 10. 1998, 98/09/0224** (ECLI:AT:VWGH:1998:1998090224.X01): Rezeptgebührenersatz für Erwerbsunfähige nur mit Zusatzrente (bestätigt den Wortlaut).
* **VwGH 8. 10. 1986, 85/09/0046** (ECLI:AT:VWGH:1986:1985090046.X01): Der Anspruch nach §§ 23 und 24 Abs 2 ist jedenfalls primär ein Sachleistungsanspruch.
* **OGH 21. 10. 2003, 10 ObS 228/03g, RS0118194:** »Auch nach Verlegung des Wohnsitzes nach Deutschland besteht weiterhin Anspruch auf Gewährung der Witwenrente nach dem KOVG 1957 […]« (nur der Rechtssatz gelesen).

## Nicht modelliert

* @nicht-modelliert 10008166/p23/abs2: Ziel der Heilfürsorge.
* § 8a Abs 2 (Antrag binnen einem Jahr nach einer Änderung der Richtsatzverordnung) und § 8a Abs 1 (Übergang) sind nicht
  modelliert.
* Der Postlauf (§ 33 Abs 3 AVG) ist nicht gerechnet: `geltend` ist der Tag, an dem die Geltendmachung als eingebracht gilt.
* § 26 Abs 2 Satz 2 und 3: Art und Umfang der Leistungen wie bei Pflichtversicherten der Österreichischen Gesundheitskasse
  (ASVG, Satzung). Das Krankengeld nach § 28 steht in `KOVG.Krankengeld`.
* @nicht-modelliert 10008166/p27/abs1: Mehrleistungen, soweit sie das Ziel der Heilfürsorge erreichen: eine Wertung ohne weitere
  Bedingung (auch alternative Methoden, VwGH 96/09/0059), und ihre Übertragung an den Träger.
* @nicht-modelliert 10008166/p24/abs3/satz1: Ersatz unvermeidlicher Reisekosten (Umfang: `KOVG.Orthopaedie` zu § 49).
* @nicht-modelliert 10008166/p26/abs2/satz2: Art, Umfang und Dauer für Zugeteilte nach den Regeln der Gesundheitskasse.
* @nicht-modelliert 10008166/p26/abs2/satz3: Krankengeld nur nach § 28 (`KOVG.Krankengeld`).
* @nicht-modelliert 10008166/p30/abs2: Anmeldung des Ersatzanspruchs durch den Träger binnen 14 Tagen.
* @nicht-modelliert 10008166/p30/abs1: Kostenersatz an den Träger und Pauschbeträge (Verordnung).
* @nicht-modelliert 10008166/p30/abs3: Verfahren zwischen Träger und Bund.
* @nicht-modelliert 10008166/p30/abs4: Streit zwischen Beschädigtem und Träger: Verfahren in Sozialrechtssachen; die Frage des
  Zusammenhangs mit der Dienstbeschädigung allein entscheidet das Bundesamt.
* @nicht-modelliert 10008166/p31/abs1/satz2-3: Verträge mit anderen Anstalten.
* @nicht-modelliert 10008166/p31/abs2: Verträge mit Ärzten, Apotheken und anderen Vertragspartnern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23, 24, 26, 27, 31, 60 KOVG, Heilfürsorge | `kovg_26_wochen`, `kovg_ersatz_nie_ueber_kosten`
namespace AustrianLawLean.KOVG.Heilfuersorge

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Der Grad nach § 9 Abs 2: nicht schwerbeschädigt, schwerbeschädigt (erwerbsfähig), erwerbsunfähig. -/
inductive Grad where
  | gering
  | schwer
  | erwerbsunfaehig
  deriving DecidableEq, Repr

/-- § 23 Abs 1 und 3 KOVG: Gibt es unentgeltliche Heilfürsorge für diese Gesundheitsstörung?
`ausDienstbeschaedigung`: als Dienstbeschädigung anerkannt oder deren Folge; die übrigen Tatsachen nennt Abs 3 Satz 2.
@key 10008166/p23/abs1/satz1
@key 10008166/p23/abs3 -/
def anspruch (ausDienstbeschaedigung : Bool) (grad : Grad) (zusatzrente krankenversichert unfallheilbehandlung : Bool) : Bool :=
  ausDienstbeschaedigung || (match grad with
    | .erwerbsunfaehig => true
    | .schwer => zusatzrente && !krankenversichert && !unfallheilbehandlung
    | .gering => false)

/-- § 23 Abs 1: Für die anerkannte Störung braucht es keinen Grad und keine Rente. -/
theorem kovg_anerkannt_immer (g : Grad) (z k u : Bool) : anspruch true g z k u = true := by
  cases g <;> simp [anspruch]

example : anspruch true .gering false true true = true := kovg_anerkannt_immer _ _ _ _

/-- § 23 Abs 3: Fremde Störungen: Erwerbsunfähige immer, Schwerbeschädigte nur mit Zusatzrente und ohne Kranken- und
Unfallversicherungsanspruch. -/
theorem kovg_fremde_stoerung :
    anspruch false .erwerbsunfaehig false true true = true ∧ anspruch false .schwer true false false = true ∧
    anspruch false .schwer true true false = false ∧ anspruch false .schwer true false true = false ∧
    anspruch false .schwer false false false = false ∧ anspruch false .gering true false false = false := by decide

/-- § 23 Abs 1 Satz 2 KOVG: Rezeptgebührenersatz ist „lediglich“ Beziehern einer Zusatzrente zu leisten. Ohne Zusatzrente
`nein`; mit ihr ist nur eine notwendige Bedingung erfüllt (`offen`).
@key 10008166/p23/abs1/satz2 -/
def rezeptgebuehrenersatz (zusatzrente : Bool) : Wertung := if zusatzrente then .offen else .nein

/-! ## Umfang (§ 24) -/

/-- Die Leistungen des § 24 Abs 1 und 2. -/
inductive Leistung where
  | aerztlicheHilfe
  | zahnbehandlung
  | heilmittel
  | hauskrankenpflege
  | anstaltspflege
  | krankengeld
  | rehabilitationsanstalt
  | kur
  | genesungsheim
  deriving DecidableEq, Repr

/-- § 24 Abs 2 Z 1 bis 3: die erweiterte Heilbehandlung. -/
def Leistung.erweitert : Leistung → Bool
  | .rehabilitationsanstalt => true
  | .kur => true
  | .genesungsheim => true
  | _ => false

/-- § 24 KOVG: Die erweiterte Heilbehandlung gebührt nur, wenn die Maßnahmen nach Abs 1 keinen genügenden Erfolg zeitigen
oder erwarten lassen (`ohneErfolg`); die Leistungen des Abs 1 hängen daran nicht. Die Kur gibt es nur „gemäß den behördlich
anerkannten Indikationen“ (`indikation`). `ja` heißt nur, dass die Leistung vom Umfang des § 24 erfasst ist. Beim Krankengeld
sagt der Umfang noch nichts: Zugeteilte erhalten es nur nach Maßgabe des § 28 (§ 26 Abs 2 Satz 3), daher `offen`.
@key 10008166/p24/abs1
@key 10008166/p24/abs2 -/
def gebuehrt (l : Leistung) (ohneErfolg : Wertung) (indikation : Wertung := .offen) : Wertung :=
  if l == .krankengeld then .offen
  else if l == .kur then ohneErfolg.und indikation
  else if l.erweitert then ohneErfolg else .ja

/-- § 24 Abs 1 und 2: Ärztliche Hilfe hängt nicht an der Erfolgsfrage, die Kur schon. -/
theorem kovg_erweitert_nur_ohne_erfolg :
    gebuehrt .aerztlicheHilfe .nein = .ja ∧ gebuehrt .kur .nein = .nein ∧ gebuehrt .kur .ja .ja = .ja ∧
    gebuehrt .kur .ja = .offen ∧ gebuehrt .kur .ja .nein = .nein ∧ gebuehrt .genesungsheim .offen = .offen ∧
    gebuehrt .krankengeld .nein = .offen := by decide

/-- § 24 Abs 3 Satz 2 KOVG: Aufenthaltskosten einer Begleitperson bei Rehabilitationsanstalt (Abs 2 Z 1) und Kur (Z 2), wenn
der Beschädigte auf Hilfe angewiesen ist und die Anstalt kein Personal dafür hat.
@key 10008166/p24/abs3/satz2 -/
def begleitpersonAufenthalt (l : Leistung) (angewiesen personalVorhanden : Bool) : Bool :=
  (l == .rehabilitationsanstalt || l == .kur) && angewiesen && !personalVorhanden

/-- § 24 Abs 3: Für das Genesungsheim (Abs 2 Z 3) nennt der Text die Begleitperson nicht. -/
theorem kovg_begleitperson :
    begleitpersonAufenthalt .kur true false = true ∧ begleitpersonAufenthalt .rehabilitationsanstalt true false = true ∧
    begleitpersonAufenthalt .genesungsheim true false = false ∧ begleitpersonAufenthalt .kur true true = false ∧
    begleitpersonAufenthalt .kur false false = false := by decide

/-! ## Krankenversicherung (§ 26) -/

/-- § 26 Abs 1 Satz 1 und 2 KOVG: Die Leistungspflicht des Krankenversicherungsträgers für Krankengeld und Anstaltspflege aus
derselben Dienstbeschädigung endet nach 26 Wochen (182 Tagen). `bisher`: schon verbrauchte Tage aus dieser Dienstbeschädigung,
auch aus früheren Erkrankungen (Satz 2); `tage`: die neu begehrten Tage. Ergebnis: die noch geschuldeten Tage.
@key 10008166/p26/abs1/satz1
@key 10008166/p26/abs1/satz2 -/
def kvTage (bisher tage : Nat) : Nat := min tage (182 - bisher)

/-- § 26 Abs 1: Über alle Erkrankungen zusammen nie mehr als 182 Tage. -/
theorem kovg_26_wochen (b t : Nat) (h : b ≤ 182) : b + kvTage b t ≤ 182 := by unfold kvTage; omega

example : 100 + kvTage 100 200 ≤ 182 := kovg_26_wochen 100 200 (by decide)

/-- § 26 Abs 1: Ausgeschöpft heißt nichts mehr, auch bei neuer Erkrankung; 26 Wochen sind 182 Tage. -/
theorem kovg_26_wochen_grenze : kvTage 0 200 = 182 ∧ kvTage 181 5 = 1 ∧ kvTage 182 5 = 0 ∧ kvTage 300 5 = 0 := by decide

/-- § 26 Abs 1 Satz 4 KOVG: Tage, die der Träger der Krankenversicherung dem Versicherten gewährt: die eigene Leistungspflicht
(`kvTage`) und darüber hinaus, solange nach den Kassenvorschriften ein Anspruch besteht (`satzungsRest` Tage), gegen Ersatz.
@key 10008166/p26/abs1/satz4 -/
def kvTageGesamt (bisher tage satzungsRest : Nat) : Nat := max (kvTage bisher tage) (min tage satzungsRest)

/-- § 26 Abs 1 Satz 4: Der Versicherte bekommt nie weniger, als die 26 Wochen ergeben, und nach ausgeschöpften 26 Wochen
die Tage der Satzung. -/
theorem kovg_kasse_weiter (b t r : Nat) :
    kvTage b t ≤ kvTageGesamt b t r ∧ (182 ≤ b → kvTageGesamt b t r = min t r) := by
  unfold kvTageGesamt kvTage
  exact ⟨Nat.le_max_left _ _, fun h => by omega⟩

example : kvTageGesamt 182 10 30 = 10 := by decide

/-- § 26 Abs 1 Satz 3 KOVG: Schließt der Satz die Leistung aus den Mitteln der Sozialversicherung aus? Ja bei der erweiterten
Heilbehandlung (§ 24 Abs 2) für Erkrankungen aus einer Dienstbeschädigung. `false` heißt nur, dass dieser Satz sie nicht
ausschließt, nicht, dass die Sozialversicherung sie gewährt.
@key 10008166/p26/abs1/satz3 -/
def sozialversicherungAusgeschlossen (ausDienstbeschaedigung : Bool) (l : Leistung) : Bool := ausDienstbeschaedigung && l.erweitert

/-- § 26 Abs 1 letzter Satz KOVG: Die Heilfürsorge nach dem KOVG ruht, solange und soweit der Beschädigte Anspruch auf
Leistungen der gesetzlichen Krankenversicherung hat. Für erweiterte Leistungen wegen einer Dienstbeschädigung, die die
Sozialversicherung nach Satz 3 nicht gewährt, ruht sie daher nicht. `kvAnspruch`: die Kasse schuldet diese Leistung; `true`
als Ergebnis heißt: Die Heilfürsorge ruht, „insoweit“ die Kasse leistet (das Maß ist nicht gerechnet).
@key 10008166/p26/abs1/satz5 -/
def kovgRuht (l : Leistung) (ausDienstbeschaedigung kvAnspruch : Bool) : Bool :=
  kvAnspruch && !sozialversicherungAusgeschlossen ausDienstbeschaedigung l

/-- § 26 Abs 1: Die Kur wegen der Dienstbeschädigung bleibt Sache der Kriegsopferversorgung, auch mit Krankenversicherung; die
ärztliche Hilfe ruht, und eine Kur wegen einer anderen Krankheit ruht, soweit die Kasse sie leistet. -/
theorem kovg_ruhen_kv :
    kovgRuht .aerztlicheHilfe true true = true ∧ kovgRuht .kur true true = false ∧ kovgRuht .kur false true = true ∧
    kovgRuht .aerztlicheHilfe true false = false := by decide

/-- § 26 Abs 2 Satz 1 KOVG: Wer als Pflichtversicherter keinen Anspruch aus der Krankenversicherung hat, wird der
Österreichischen Gesundheitskasse zugeteilt. Für Beschädigte, die gar nicht pflichtversichert sind, sagt der Satz nichts
(`offen`).
@key 10008166/p26/abs2/satz1 -/
def zugeteilt (pflichtversichert kvAnspruch : Bool) : Wertung :=
  if kvAnspruch then .nein else if pflichtversichert then .ja else .offen

/-- § 26 Abs 2: die drei Fälle. -/
theorem kovg_zuteilung : zugeteilt true false = .ja ∧ zugeteilt true true = .nein ∧ zugeteilt false false = .offen := by decide

/-- § 26 Abs 3 KOVG: Von welchem Tag an das Krankengeld nach dem Ende der Leistungspflicht zusteht. `ende`: letzter Tag der
Leistungspflicht; `geltend`: Tag der Geltendmachung. Bis 42 Tage nach dem Ende rückwirkend ab dem Folgetag, sonst erst ab der
Geltendmachung. Fällt der 42. Tag auf einen freien Tag, bleibt die Zeit bis zum nächsten Werktag offen (`none`); `none` auch,
wenn die Frist die Unterbrechung 2020 berührt, der Satz nicht gilt (nicht pflicht- oder freiwillig versichert) oder die
Leistungspflicht vor der heutigen Fassung (1. 1. 2020) endete.
@key 10008166/p26/abs3 -/
def krankengeldAb (pflichtOderFreiwilligVersichert : Bool) (ende geltend : Datum) : Option Datum :=
  let letzter := Datum.plusTage ende 42
  if !pflichtOderFreiwilligVersichert || Datum.lt ende (Fassungen.seit .p26) || Frist.beruehrt2020 ende letzter then none
  else if Datum.le geltend letzter then some (Datum.folgetag ende)
  else if Datum.le geltend (fristendeAvg33 letzter) then none
  else some geltend

/-- § 26 Abs 3: Ende am 30. Juni 2026: der 42. Tag ist Dienstag, der 11. August. Ende am 27. Juni: der 42. Tag ist Samstag,
der 8. August; eine Meldung am Montag, dem 10., ist offen, am 11. zu spät. -/
theorem kovg_sechs_wochen_grenze :
    krankengeldAb true ⟨2026, 6, 30⟩ ⟨2026, 8, 11⟩ = some ⟨2026, 7, 1⟩ ∧
    krankengeldAb true ⟨2026, 6, 30⟩ ⟨2026, 8, 12⟩ = some ⟨2026, 8, 12⟩ ∧
    krankengeldAb true ⟨2026, 6, 27⟩ ⟨2026, 8, 10⟩ = none ∧
    krankengeldAb true ⟨2026, 6, 27⟩ ⟨2026, 8, 11⟩ = some ⟨2026, 8, 11⟩ := by decide +kernel

/-! ## Kostenersatz (§§ 27, 31, 60) -/

/-- § 27 Abs 2 KOVG: Ersatz selbst getragener Kosten nur, wenn die Inanspruchnahme aus zwingenden Gründen nicht möglich war;
höchstens in der Höhe, die der Bund nach § 31 getragen hätte. Vorausgesetzt ist, dass ein Anspruch auf Heilfürsorge (§ 23)
besteht.
`nurUnzumutbar`: es wird nur geltend gemacht, die Inanspruchnahme sei unzumutbar gewesen; das ist kein zwingender Grund
(VwGH 83/09/0196).
@key 10008166/p27/abs2 -/
def ersatzOhneInanspruchnahme (zwingendeGruende : Wertung) (nurUnzumutbar : Bool) (kostenCent bundCent : Nat) : Option Nat :=
  match (if nurUnzumutbar then Wertung.nein else zwingendeGruende) with
  | .ja => some (min kostenCent bundCent)
  | .nein => some 0
  | .offen => none

/-- § 27 Abs 2: Nie mehr als die eigenen Kosten und nie mehr als der Bund getragen hätte. -/
theorem kovg_ersatz_nie_ueber_kosten (w : Wertung) (u : Bool) (k b e : Nat) (h : ersatzOhneInanspruchnahme w u k b = some e) :
    e ≤ k ∧ e ≤ b := by
  cases w <;> cases u <;> simp [ersatzOhneInanspruchnahme] at h <;> omega

example : (40000 : Nat) ≤ 50000 ∧ 40000 ≤ 40000 := kovg_ersatz_nie_ueber_kosten .ja false 50000 40000 40000 (by decide)

/-- **Rechtsprechungssatz** (VwGH 83/09/0196, ECLI:AT:VWGH:1984:1983090196.X01): Bloße Unzumutbarkeit ist kein zwingender
Grund; dann wird nichts ersetzt, wie immer der Grund sonst beurteilt würde. -/
theorem vwgh_83_09_0196 (w : Wertung) (k b : Nat) : ersatzOhneInanspruchnahme w true k b = some 0 := rfl

example : ersatzOhneInanspruchnahme .ja true 50000 40000 = some 0 := vwgh_83_09_0196 _ _ _

/-- **Rechtsprechungssatz** (VwGH 84/09/0093, ECLI:AT:VWGH:1986:1984090093.X01): Ein krankenversicherter Erwerbsunfähiger hat
auch für eine fremde Störung Anspruch (zum Umfang sagt der Satz im Modell nichts). -/
theorem vwgh_84_09_0093 (z u : Bool) : anspruch false .erwerbsunfaehig z true u = true := rfl

example : anspruch false .erwerbsunfaehig false true true = true := vwgh_84_09_0093 false true

/-- § 31 Abs 1 Satz 1 KOVG: Öffentlichen Krankenanstalten ersetzt der Bund die Pflegegebühren der allgemeinen Klasse, sofern
nicht ein Sozialversicherungsträger leisten muss.
@key 10008166/p31/abs1/satz1 -/
def bundErsetztPflegegebuehr (oeffentlicheAnstalt svLeistungspflicht : Bool) : Option Bool :=
  if !oeffentlicheAnstalt then none else some (!svLeistungspflicht)

/-- Die Versorgung eines Beschädigten mit Wohnsitz oder Aufenthalt im Ausland (§ 60). -/
inductive Auslandsleistung where
  | geld
  | heilbehandlung
  | selbstbeschafftesHilfsmittel
  deriving DecidableEq, Repr

/-- § 60 KOVG: Geldleistungen bleiben unberührt; für eine notwendige Heilbehandlung und für selbst beschaffte Hilfsmittel
gibt es nur Kostenersatz bis zur Höhe dessen, was der Bund im Inland getragen hätte. `betragCent`: die Geldleistung bzw. die
eigenen Kosten; `inlandCent`: der Aufwand des Bundes im Inland; `notwendig` zählt nur bei der Heilbehandlung. Vorausgesetzt
ist, dass der Anspruch auf die Leistung im Inland besteht.
@key 10008166/p60/t1 -/
def auslandCent (l : Auslandsleistung) (notwendig : Wertung) (betragCent inlandCent : Nat) : Option Nat :=
  match l with
  | .geld => some betragCent
  | .heilbehandlung =>
    match notwendig with
    | .ja => some (min betragCent inlandCent)
    | .nein => some 0
    | .offen => none
  | .selbstbeschafftesHilfsmittel => some (min betragCent inlandCent)

/-- § 60: Ein Wohnsitz im Ausland kürzt die Geldleistung nie; der Kostenersatz übersteigt den Inlandsaufwand nie. -/
theorem kovg_ausland (l : Auslandsleistung) (w : Wertung) (b i e : Nat) (h : auslandCent l w b i = some e) :
    (l = .geld → e = b) ∧ (l ≠ .geld → e ≤ i) := by
  cases l <;> cases w <;> simp [auslandCent] at h ⊢ <;> omega

example : auslandCent .heilbehandlung .ja 900 500 = some 500 := by decide

/-! ## Zum Stichtag -/

/-- § 23: `anspruch` zum Stichtag (Tag, für den gefragt wird): `none` vor der heutigen Fassung. -/
def anspruchAm (stichtag : Grundlagen.Datum) (ausDienstbeschaedigung : Bool) (grad : Grad) (zusatzrente krankenversichert unfallheilbehandlung : Bool) : Option Bool :=
  Fassungen.gilt .p23 stichtag (anspruch ausDienstbeschaedigung grad zusatzrente krankenversichert unfallheilbehandlung)

example : anspruchAm ⟨1997, 12, 31⟩ true .erwerbsunfaehig false false false = none := by decide

/-- § 24: `gebuehrt` zum Stichtag (Tag, für den gefragt wird): `none` vor der heutigen Fassung. -/
def gebuehrtAm (stichtag : Grundlagen.Datum) (l : Leistung) (ohneErfolg : Wertung) (indikation : Wertung := .offen) :
    Option Wertung :=
  Fassungen.gilt .p24 stichtag (gebuehrt l ohneErfolg indikation)

example : gebuehrtAm ⟨2001, 12, 31⟩ .kur .ja = none := by decide

/-- § 26 Abs 1: `kvTageGesamt` zum Stichtag (Tag, für den gefragt wird): `none` vor der heutigen Fassung. -/
def kvTageGesamtAm (stichtag : Grundlagen.Datum) (bisher tage satzungsRest : Nat) : Option Nat :=
  Fassungen.gilt .p26 stichtag (kvTageGesamt bisher tage satzungsRest)

example : kvTageGesamtAm ⟨2019, 12, 31⟩ 182 10 30 = none := by decide

/-- § 60: `auslandCent` zum Stichtag (Tag, für den gefragt wird): `none` vor der heutigen Fassung. -/
def auslandCentAm (stichtag : Grundlagen.Datum) (l : Auslandsleistung) (notwendig : Wertung) (betragCent inlandCent : Nat) : Option (Option Nat) :=
  Fassungen.gilt .p60 stichtag (auslandCent l notwendig betragCent inlandCent)

example : auslandCentAm ⟨1980, 6, 30⟩ .geld .ja 900 500 = none := by decide

end AustrianLawLean.KOVG.Heilfuersorge
