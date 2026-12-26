import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Rücktritt und Kündigung des Versicherungsnehmers (§§ 5c, 8, 96 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), geltende Fassung am 4. Dezember 2026. VersVG § 5c (`NOR40279617`, in Kraft ab
1. Oktober 2026), § 8 (`NOR40138452`), § 96 (`NOR12037690`).

Zitate:
* **§ 5c Abs 1 VersVG:** „Der Versicherungsnehmer kann vom Versicherungsvertrag innerhalb von 14 Tagen,
  bei Lebensversicherungen innerhalb von 30 Tagen, ohne Angabe von Gründen zurücktreten.“
* **§ 5c Abs 2 VersVG:** „Die Frist für die Ausübung des Rücktrittsrechts beginnt mit dem Tag, an dem
  der Versicherungsvertrag zustande gekommen ist und der Versicherungsnehmer darüber informiert worden
  ist, jedoch nicht bevor der Versicherungsnehmer folgende Informationen erhalten hat: 1. den
  Versicherungsschein (§ 3), 2. die Versicherungsbedingungen, 3. die Bestimmungen über die Festsetzung
  der Prämie, soweit diese nicht im Antrag bestimmt ist, und über vorgesehene Änderungen der Prämie
  sowie 4. eine Belehrung über das Rücktrittsrecht (Abs. 3).“
* **§ 5c Abs 3 letzter Satz VersVG:** „Eine Rücktrittsbelehrung, die derart fehlerhaft ist, dass sie dem
  Versicherungsnehmer die Möglichkeit nimmt, sein Rücktrittsrecht im Wesentlichen unter denselben
  Bedingungen wie bei zutreffender Belehrung auszuüben, ist einer fehlenden Belehrung gleichzuhalten.“
* **§ 5c Abs 4 VersVG (Auszug):** „Der Rücktritt ist in geschriebener Form gegenüber dem Versicherer zu
  erklären. […] Die Rücktrittsfrist ist gewahrt, wenn die Rücktrittserklärung innerhalb der Frist
  abgesendet wird.“
* **§ 5c Abs 5 VersVG:** „Das Rücktrittsrecht erlischt spätestens einen Monat nach Zugang des
  Versicherungsscheins einschließlich einer Belehrung über das Rücktrittsrecht. Abs. 3 letzter Satz ist
  anzuwenden.“
* **§ 5c Abs 7 VersVG:** „Die vorstehenden Absätze gelten nicht 1. für Versicherungsverträge über
  Großrisiken gemäß § 5 Z 34 VAG 2016; 2. für im Fernabsatz geschlossene Versicherungsverträge von
  Verbrauchern im Sinne des § 1a Fern- und Auswärtsgeschäfte-Gesetzes (FAGG), BGBl. I Nr. 33/2014, es sei
  denn, es handelt sich um eine Lebensversicherung. Auf Verträge nach Z 2 sind § 13a, § 18b und § 18c FAGG
  anzuwenden, auf Lebensversicherungen nur § 13a FAGG.“
* **§ 15a Abs 1 VersVG** (`NOR40204674`): „Auf eine Vereinbarung, die von den Vorschriften der § 1a, § 1b, § 1c, § 1d, § 3, § 5 Abs. 1 bis 3,
  § 5a, § 5b, § 5c, § 6 Abs. 1 bis 3 und Abs. 5, § 8 Abs. 2 und 3, § 11, § 11a, § 11b, § 11c, § 11d, § 12 und § 14 zum Nachteil des
  Versicherungsnehmers abweicht, kann sich der Versicherer nicht berufen.“
* **§ 8 Abs 1 VersVG:** „Eine Vereinbarung, nach welcher ein Versicherungsverhältnis als stillschweigend
  verlängert gilt, wenn es nicht vor dem Ablauf der Vertragszeit gekündigt wird, ist insoweit nichtig,
  als sich die jedesmalige Verlängerung auf mehr als ein Jahr erstreckt.“
* **§ 8 Abs 2 VersVG:** „Ist ein Versicherungsverhältnis auf unbestimmte Zeit eingegangen (dauernde
  Versicherung), so kann es von beiden Teilen nur für den Schluß der laufenden Versicherungsperiode
  gekündigt werden. Die Kündigungsfrist muß für beide Teile gleich sein und darf nicht weniger als einen
  Monat, nicht mehr als drei Monate betragen. Auf das Kündigungsrecht können die Parteien einverständlich
  bis zur Dauer von zwei Jahren verzichten.“
* **§ 8 Abs 3 Satz 1 VersVG:** „Ist der Versicherungsnehmer Verbraucher (§ 1 Abs. 1 Z 2 KSchG), so kann
  er ein Versicherungsverhältnis, das er für eine Dauer von mehr als drei Jahren eingegangen ist, zum
  Ende des dritten Jahres oder jedes darauffolgenden Jahres unter Einhaltung einer Frist von einem Monat
  kündigen.“
* **§ 96 Abs 1 VersVG:** „Nach dem Eintritt eines Versicherungsfalles ist jeder Teil berechtigt, das
  Versicherungsverhältnis zu kündigen.“
* **§ 96 Abs 2 VersVG:** „Die Kündigung ist nur bis zum Ablauf eines Monates seit dem Abschluß der
  Verhandlungen über die Entschädigung zulässig. Der Versicherer hat eine Kündigungsfrist von einem
  Monat einzuhalten. Der Versicherungsnehmer kann nicht für einen späteren Zeitpunkt als den Schluß der
  laufenden Versicherungsperiode kündigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **OGH 7 Ob 83/26w** (`ECLI:AT:OGH0002:2026:0070OB00083.26W.0917.000`, 17. September 2026, Lebensversicherung; Suche in den Entscheidungstexten, 26. Dezember 2026)
  zu § 5c Abs 5: Die Monatsfrist ist »dahin auszulegen, dass sie jedenfalls nicht vor der in Abs 1 leg cit genannten Rücktrittsfrist von 30 Tagen enden kann«
  (`erloschenTag`, `leben_februar_dreissig_tage`). Sie läuft auch, wenn die Versicherungsbedingungen noch fehlen, und Schein und Belehrung müssen nicht
  gemeinsam zugehen; auch eine Belehrung erst nach dem Vertragsabschluss setzt sie in Gang. Die Abfrage nach der Norm (‚VersVG §5c‘) hatte am 4. Dezember 2026 nichts ergeben.
* Abfrage `ris.py judikatur "VersVG §8" --gericht Justiz` (34 Treffer, die ersten zehn gesichtet):
  **RS0130859** (OGH): »Das Unterbleiben der Zurückweisung eines während des noch aufrechten
  Versicherungsverhältnisses erklärten „Widerrufs“ einer zuvor wirksam erfolgten Kündigung, ist als
  Zustimmung zu dem darin gelegenen Anbot auf Fortführung des bisherigen Versicherungsverhältnisses
  anzusehen.« Das betrifft den Widerruf einer Kündigung und ist nicht modelliert.

* **Fristende am freien Tag** (Abfrage `ris.py judikatur "ABGB §903" --gericht Justiz`, 24. Dezember 2026, 19 Rechtssätze):
  OGH RS0017537 (`ECLI:AT:OGH0002:1992:RS0017537`): »§ 903 Satz 3 ABGB (in Verbindung mit Fristenablauf - HemmungsG BGBl 1961/37) bezieht sich gleichermaßen auf Erklärungsfristen und Erklärungstermine (materiellrechtlicher Art).«
  OGH RS0122645 (`ECLI:AT:OGH0002:2007:RS0122645`): »Zwar müssen Erklärungen innerhalb materiell-rechtlicher Fristen zugehen, sodass die Absendung im Gegensatz zu prozessualen Fristen nicht genügt.«
  Das Fristenablauf-Hemmungsgesetz BGBl 1961/37, auf das sich RS0017537 bezieht, ist seit 31. Dezember 2011 aufgehoben (laut `Grundlagen.Fristende`; das Gesetz
  selbst hier nicht gelesen). Für Fristenden bis 2011 erfasste es laut derselben Stelle den Karfreitag; das Modell lässt ihn auch dort `offen` (vorsichtiger als nötig).
  Gegenlinie OGH RS0017546 (zu § 38 Abs 1 VersVG, siehe `VersVG.Praemienverzug`): »§ 903 Satz 3 ABGB gilt nur für rechtsgeschäftliche Fristen oder Termine, nicht aber für Verjährungsfristen und Klagsausschlußfristen.« Nach unserer Lesart ist sie durch die neuere Rechtsprechung
  (7 Ob 157/07z, 1 Ob 55/13i: alle materiellrechtlichen Fristen des Privatrechts) überholt; ausdrücklich aufgehoben wurde sie nicht.

## Befunde

* **Fehlende Belehrung hält das Rücktrittsrecht offen** (`ohne_belehrung_nie_verfristet`): Solange die
  Informationen nach § 5c Abs 2 nicht vollständig sind (und die Belehrung nicht fehlerhaft ist), beginnt
  die Rücktrittsfrist nicht; nur das Erlöschen nach Abs 5 begrenzt sie, und das erst mit Zugang des
  Versicherungsscheins samt (ordnungsgemäßer) Belehrung.
* **Lebensversicherung 30, sonst 14 Tage** (`rucktritt_14_oder_30_tage`). Auch wenn Schein und Belehrung im Februar kommen, bleiben bei der
  Lebensversicherung volle 30 Tage, obwohl der Monat nach Abs 5 kürzer ist (`leben_februar_dreissig_tage`).
* **Kündigungsfrist nur gleich und 1 bis 3 Monate** (`kuendigungsfrist_unsymmetrisch_unzulaessig`).
* **Verbraucher können nach drei Jahren, aber nicht davor kündigen**: gezeigt an vier Terminen eines
  Vertrags auf 5 Jahre ab dem 1. März 2026 (`verbraucher_nicht_vor_drei_jahren`), kein allgemeiner Satz.
* **Kündigung nach dem Versicherungsfall ist früher möglich als später** (`kuendigung_fall_monoton`).
* **Zurückrechnung nach § 8 Abs 3 an einem freien Tag:** Zwischen dem vorangehenden Werktag und dem rechnerisch letzten Tag ist offen, ob die
  Kündigung noch rechtzeitig ist (`verbraucher_allerheiligen_offen`).
* **Fristende am Wochenende** (§ 5c Abs 1 und § 96 Abs 2 Satz 1): Endet die Frist am Samstag, Sonntag oder Feiertag,
  ist die Erklärung am nächsten Werktag noch rechtzeitig (`Faelle.UrlaubKreta.kuendigung_nach_versicherungsfall`:
  10. April 2027 ist ein Samstag, der 12. genügt).

**Annahmen:** (1) Tage und Datum nach `AVG.Fristen` (Jahr ab 2000); „innerhalb von 14 Tagen“ endet am
14. Tag nach dem Beginntag (Tag des Ereignisses nicht mitgezählt, wie § 902 ABGB; hier nur als Rechenregel,
nicht geprüft). Endet eine vorwärts laufende Frist, bis zu der der Versicherungsnehmer erklären muss
(Abs 1, Abs 5, § 96 Abs 2 Satz 1), an einem Samstag, Sonntag oder Feiertag, genügt der nächste Werktag
(§ 903 Satz 3 ABGB; der Samstag nach Art 5 EuFrÜb; `Grundlagen.Fristende`, `Regel.zivilrecht`); dass das für
diese Fristen des VersVG gilt, ist eine Anwendung der allgemeinen Regel, keine Entscheidung zum VersVG (Abfragen
‚VersVG §5c‘ und ‚VersVG §96‘, kein Treffer zum Fristende). Am Karfreitag bleibt das Ende offen (Issue #832).
Die Zurückrechnung vom Kündigungstermin (§ 8 Abs 3) ist keine vorwärts laufende Frist: Art 5 EuFrÜb gilt dort nicht, ob § 903 Satz 3 spiegelbildlich
anzuwenden ist, ist offen (OGH 10 ObS 90/20p, siehe `Grundlagen.Fristende`). Das Modell rechnet beide Enden (`Fristfunktion.rueckwaerts`): bis zum
vorangehenden Werktag `ja`, nach dem rechnerisch letzten Tag `nein`, dazwischen `offen`. Eine Entscheidung zu § 8 Abs 3, die eine Lesart trägt, wurde
nicht gefunden (Abfrage ‚VersVG §8 Abs3‘, 24. Dezember 2026, 8 Rechtssätze). RS0024393 (OGH 2 Ob 39/55, ECLI:AT:OGH0002:1955:RS0024393) betrifft nur den
Termin selbst, nicht diesen Tag: »Der Kündigungstermin wird nicht dadurch um einen Tag verschoben, daß der Fünfzehnte auf einen Sonntag oder Feiertag fällt.«
Nicht verschoben wird das Ende der Kündigungsfrist des Versicherers (§ 96 Abs 2 Satz 2): Bis dahin ist keine Handlung vorzunehmen, die Kündigung wirkt
durch bloßen Zeitablauf. Gegenlesart: Wer die Kündigungsfrist als Frist im Sinn des § 903 liest, ließe sie erst am nächsten Werktag enden; das Modell
folgt dem nicht. Bei § 96 ist der Tag der
Erklärung der Tag des Zugangs; bei § 5c genügt die Absendung (Abs 4).
(2) § 5c Abs 2: Die Frist beginnt mit dem späteren der Tage Vertragsabschluss und Erhalt aller Informationen
nach Z 1 bis 4 (`beginn`). (3) Bei § 8 Abs 3 ist der Kündigungstermin der Jahrestag des
Versicherungsbeginns (das „Ende“ des Versicherungsjahres wird vereinfacht als Jahrestag gerechnet; das
Gesetz sagt dazu nur „Ende des dritten Jahres“). (4) Ob die Belehrung ordnungsgemäß ist (Abs 3,
auch Muster Anlage A) entscheidet der Aufrufer: eine fehlerhafte Belehrung zählt als fehlende. (5) Es gibt keine abweichende Vereinbarung
(§ 903 Satz 3 ABGB: ‚vorbehaltlich gegenteiliger Vereinbarung‘). Bei § 5c und § 8 Abs 3 könnte sich der Versicherer auf eine Abweichung zum Nachteil
des Versicherungsnehmers nach § 15a Abs 1 nicht berufen; § 96 ist dort nicht genannt.

## Zeitlicher Bereich

* § 5c: Verträge ab 2019; davor `VersVG.RuecktrittAlt`. Der Ausschluss für den Fernabsatz (Abs 7 Z 2) gilt erst für Verträge nach dem 30. September 2026
  (§ 191c Abs 25); für ältere ist `fernabsatzVerbraucher` nicht zu setzen. Abs 5 gilt für jeden Rücktritt ab 2019 (§ 191c Abs 24).
* § 8 Abs 3: Verträge nach dem 31. März 1994. Ältere kann ein Verbraucher, wenn sie für mehr als drei Jahre geschlossen sind, mit sechs Monaten Frist zum Ende jeder Versicherungsperiode kündigen, die zum
  31. Dezember 1999 oder später endet (§ 191b Abs 3, `Geltung.altvertragKuendbar`). Die Funktionen rechnen nur mit Tagen ab dem Jahr 2000.

## Nicht modelliert

* @nicht-modelliert p5c/abs3/satz1: Mindestinhalt der Belehrung; ob sie genügt, ist Eingabe.
* @nicht-modelliert p5c/abs3/z1: ebenso, Frist und Beginn.
* @nicht-modelliert p5c/abs3/z2: ebenso, Anschrift.
* @nicht-modelliert p5c/abs3/z3: ebenso, Hinweis auf Abs 4 bis 6.
* @nicht-modelliert p5c/abs3/s1/satz1: Wer das Muster der Anlage A verwendet, belehrt richtig.
* @nicht-modelliert p5c/abs4/satz1: Der Rücktritt braucht die geschriebene Form (`VersVG.Form.formErfuellt`).
* @nicht-modelliert p5c/abs4/satz2: Empfang durch den Versicherungsagenten (§ 45).
* @nicht-modelliert p5c/abs6: Prämie für die vorläufige Deckung.
* @nicht-modelliert p8/abs2/satz1: Ein unbefristeter Vertrag endet nur zum Schluss der laufenden Versicherungsperiode (Länge: `VersVG.Dauer.periodeMonate`).
* @nicht-modelliert p8/abs3/satz2: Rückzahlung von Rabatten für eine lange Laufzeit.
* @nicht-modelliert p96/abs3: aufgehoben.
* § 5c Abs 3 im Einzelnen (Inhalt der Belehrung, Anlage A), Abs 6 (Prämie für vorläufige Deckung), die
  Anwendungsfälle des Abs 7 im Einzelnen; ob ein Großrisiko oder ein Fernabsatzvertrag eines Verbrauchers vorliegt, ist Parameter.
* Der Rücktritt bei Fernabsatz nach §§ 13a, 18b, 18c FAGG (mit den Ausnahmen des § 18b Abs 5 und 7): `status` liefert dort `nachFagg`,
  `moeglich` `offen`; zur Rücktrittsfunktion nach § 13a siehe `FAGG.OnlineRuecktritt`.
* § 8: Kündigung zu einem Stichtag bei Mehrjahresverträgen im Einzelnen (Abs 3 Satz 2: Ersatz von
  Vorteilen), Sonderkündigungsrechte anderer Bestimmungen.
* § 96: Abschluss der Verhandlungen über die Entschädigung als Tatsache (Parameter), die Wirkung der
  Kündigung auf die Prämie, Widerruf einer Kündigung (OGH RS0130859).
* Wiederholung nach Wegfall der Kündigung, Rückabwicklung nach Rücktritt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5c, 8, 96 VersVG | `ohne_belehrung_nie_verfristet`, `verbraucher_allerheiligen_offen`, `kuendigungsfrist_unsymmetrisch_unzulaessig`, `kuendigung_fall_monoton`

namespace AustrianLawLean.VersVG.Beendigung

open AVG.Fristen
open Grundlagen.Wertung (Wertung)
open Grundlagen.WertungSchnittstelle
open Grundlagen.Fristende (Fristkalender Regel Ende argKalender Fristfunktion)

/-! ## Rücktritt (§ 5c) -/

/-- Ein Rücktritt des Versicherungsnehmers nach § 5c VersVG. -/
structure Ruecktritt where
  /-- Lebensversicherung: 30 statt 14 Tage (Abs 1). -/
  lebensversicherung : Bool := false
  /-- Abs 7 Z 1: Versicherungsvertrag über ein Großrisiko. Parameter des Aufrufers. -/
  grossrisiko : Bool
  /-- Abs 7 Z 2: im Fernabsatz geschlossener Vertrag eines Verbrauchers (§ 1a FAGG); bei Lebensversicherung ohne Wirkung. -/
  fernabsatzVerbraucher : Bool
  /-- Tag, an dem der Versicherungsvertrag zustande gekommen ist (Abs 2). -/
  zustandegekommen : Datum
  /-- Tag, an dem der Versicherungsnehmer alle Informationen nach Abs 2 Z 1 bis 4 erhalten hat
      (Versicherungsschein, Bedingungen, Prämienbestimmungen, ordnungsgemäße Belehrung); `none`,
      solange etwas fehlt oder die Belehrung fehlerhaft ist (Abs 3 letzter Satz). -/
  informationenVollstaendig : Option Datum := none
  /-- Tag des Zugangs des Versicherungsscheins einschließlich einer ordnungsgemäßen Belehrung
      (Abs 5), falls erfolgt. -/
  scheinMitBelehrung : Option Datum := none
  /-- Tag, an dem der Versicherungsnehmer die Rücktrittserklärung abgesendet hat (Abs 4 Satz 3). -/
  abgesendet : Datum
  deriving DecidableEq, Repr

/-- § 5c Abs 7: Die Abs 1 bis 6 gelten nicht (Großrisiko; Fernabsatz eines Verbrauchers, außer Lebensversicherung).
    * @key p5c/abs7 -/
def Ruecktritt.ausgenommen (r : Ruecktritt) : Bool := r.grossrisiko || (r.fernabsatzVerbraucher && !r.lebensversicherung)

/-- Ausgang der Prüfung des Rücktritts. -/
inductive Status where
  /-- Kein Rücktrittsrecht nach § 5c (Abs 7 Z 1, Großrisiko). -/
  | ausgeschlossen
  /-- § 5c gilt nicht (Abs 7 Z 2, Fernabsatz); Rücktritt nach §§ 13a, 18b, 18c FAGG, nicht gerechnet. -/
  | nachFagg
  /-- Die Rücktrittsfrist läuft (noch) nicht, weil die Informationen nach Abs 2 fehlen: Rücktritt
      möglich. -/
  | fristLaeuftNicht
  /-- Rücktrittserklärung innerhalb der Frist abgesendet. -/
  | rechtzeitig
  /-- Frist abgelaufen oder Recht nach Abs 5 erloschen. -/
  | verfristet
  /-- Das Fristende liegt am Karfreitag und ist nicht geklärt, und es kommt darauf an. -/
  | offen
  deriving DecidableEq, Repr

/-- § 5c Abs 1: Länge der Rücktrittsfrist in Tagen: 14, bei Lebensversicherung 30.
    * @key p5c/abs1 -/
def fristTage (lebensversicherung : Bool) : Nat := if lebensversicherung then 30 else 14

/-- § 5c Abs 2: Beginn der Frist, sobald der Vertrag zustande gekommen ist und alle Informationen
    erhalten sind (der spätere der beiden Tage), sonst `none`.
    * @key p5c/abs2 -/
def beginn (r : Ruecktritt) : Option Tag :=
  match r.informationenVollstaendig with
  | none => none
  | some d => some (max r.zustandegekommen.toTag d.toTag)

/-- **Ende einer vorwärts berechneten Frist** dieses Moduls, bis zu der eine Erklärung abzugeben ist: fällt der rechnerische
    letzte Tag auf einen Samstag, Sonntag oder Feiertag, endet die Frist am nächsten Werktag (`Grundlagen.Fristende`,
    `Regel.zivilrecht`; Annahme 1). -/
def fristEnde (k : Fristkalender) (rechnerisch : Tag) : Ende := Regel.zivilrecht.ende k rechnerisch

/-- § 5c Abs 5: der rechnerisch letzte Tag vor dem Erlöschen, wenn Schein samt Belehrung am Tag `z` zugingen: ein Monat, aber nie weniger als
    die Rücktrittsfrist nach Abs 1 (OGH 7 Ob 83/26w). Das wirkt nur bei der Lebensversicherung, wenn der Monat kürzer als 30 Tage ist (Zugang Ende
    Jänner oder im Februar).
    * @key p5c/abs5 -/
def erloschenTag (r : Ruecktritt) (z : Datum) : Tag := max (plusMonate z 1).toTag (z.toTag + fristTage r.lebensversicherung)

/-- § 5c Abs 5: Das Recht ist spätestens einen Monat nach Zugang des Versicherungsscheins samt
    Belehrung erloschen (`erloschenTag`), wenn die Erklärung erst später abgesendet wurde. `offen` nur, wenn das Ende am
    Karfreitag liegt und es darauf ankommt. -/
def erloschen (r : Ruecktritt) (k : Fristkalender := argKalender) : Wertung :=
  match r.scheinMitBelehrung with
  | none => .nein
  | some z => ((fristEnde k (erloschenTag r z)).rechtzeitig r.abgesendet.toTag).nicht

/-- § 5c Abs 1, 2 und 4 ohne das Erlöschen nach Abs 5: die Frist von 14 bzw. 30 Tagen. -/
def statusNachFrist (r : Ruecktritt) (k : Fristkalender) : Status :=
  match beginn r with
  | none => .fristLaeuftNicht
  | some b =>
    match (fristEnde k (b + fristTage r.lebensversicherung)).rechtzeitig r.abgesendet.toTag with
    | .ja => .rechtzeitig
    | .nein => .verfristet
    | .offen => .offen

/-- § 5c Abs 1, 2, 4, 5 und 7 VersVG: Status des Rücktritts. Steht die Verfristung schon nach Abs 1 und 2 fest,
    bleibt es dabei, auch wenn das Erlöschen nach Abs 5 offen ist.
    * @key p5c/abs3/s1/satz2
    * @key p5c/abs4/satz3 -/
def status (r : Ruecktritt) (k : Fristkalender := argKalender) : Status :=
  if r.grossrisiko then .ausgeschlossen
  else if r.ausgenommen then .nachFagg
  else match erloschen r k with
    | .ja => .verfristet
    | .nein => statusNachFrist r k
    | .offen => if statusNachFrist r k = .verfristet then .verfristet else .offen

/-- Ist der Rücktritt nach § 5c möglich? `offen`, wenn der Status offen ist; `nein` bei Großrisiko (§ 5c gilt nicht, andere Rücktrittsrechte sind
    nicht geprüft); im Fernabsatz (§ 5c Abs 7 Z 2) `offen`, weil dort das FAGG gilt, dessen Voraussetzungen nicht gerechnet werden. -/
def moeglich : Status → Wertung
  | .rechtzeitig => .ja
  | .fristLaeuftNicht => .ja
  | .offen => .offen
  | .nachFagg => .offen
  | .ausgeschlossen => .nein
  | .verfristet => .nein

/-- Die Zuordnung von Status zu ‚Rücktritt möglich?‘, je Ausgang. -/
theorem moeglich_je_status :
    moeglich .rechtzeitig = .ja ∧ moeglich .fristLaeuftNicht = .ja ∧ moeglich .offen = .offen ∧
    moeglich .nachFagg = .offen ∧ moeglich .ausgeschlossen = .nein ∧ moeglich .verfristet = .nein := by
  decide

/-! ## Kündigung (§ 8) -/

/-- § 8 Abs 1: Eine stillschweigende Verlängerung ist nur wirksam, soweit sie sich je Verlängerung auf
    höchstens ein Jahr (12 Monate) erstreckt.
    * @key p8/abs1 -/
def verlaengerungZulaessig (monate : Nat) : Bool := decide (monate ≤ 12)

/-- § 8 Abs 2 Satz 2: Bei dauernder Versicherung muss die Kündigungsfrist für beide Teile gleich sein
    und darf nicht weniger als einen Monat und nicht mehr als drei Monate betragen.
    * @key p8/abs2/satz2 -/
def kuendigungsfristZulaessig (monateVN monateVR : Nat) : Bool :=
  decide (monateVN = monateVR) && decide (1 ≤ monateVN) && decide (monateVN ≤ 3)

/-- § 8 Abs 2 Satz 3: Verzicht auf das Kündigungsrecht höchstens bis zur Dauer von zwei Jahren.
    * @key p8/abs2/satz3 -/
def verzichtZulaessig (monate : Nat) : Bool := decide (monate ≤ 24)

/-- § 8 Abs 3 Satz 1: der rechnerisch letzte Tag, an dem die Erklärung einen Monat vor dem Termin liegt (`plusMonate erklaerung 1` nicht nach dem
    Termin): ein Monat zurück (`DatumZurueck.monateZurueck`), am Monatsende der letzte Tag des Vormonats. -/
def letzterKuendigungstag (termin : Datum) : Datum :=
  let v := Grundlagen.DatumZurueck.monateZurueck termin 1
  if termin.tag = Grundlagen.Datum.tageImMonat termin.jahr termin.monat then
    ⟨v.jahr, v.monat, Grundlagen.Datum.tageImMonat v.jahr v.monat⟩
  else v

/-- § 8 Abs 3 Satz 1: Ein Verbraucher kann einen für mehr als drei Jahre eingegangenen Vertrag zum Ende
    des dritten Jahres oder jedes darauffolgenden Jahres mit einer Frist von einem Monat kündigen.
    `laufzeitMonate` ist die vereinbarte Dauer, `beginn` der Versicherungsbeginn, `termin` der
    gewünschte Termin (Jahrestag, vereinfacht), `erklaerung` der Tag des Zugangs der Kündigung. Die Frist ist zurückberechnet
    (`Fristfunktion.rueckwaerts`): `ja` bis zum vorangehenden Werktag des rechnerisch letzten Tages, `nein` danach, dazwischen `offen`.
    * @key p8/abs3/satz1 -/
def verbraucherKuendigungZulaessig (verbraucher : Bool) (laufzeitMonate : Nat) (beginn termin erklaerung : Datum)
    (k : Fristkalender := argKalender) : Wertung :=
  Wertung.und
    (Wertung.ofBool (verbraucher && decide (36 < laufzeitMonate) &&
      (List.range 100).any (fun n =>
        decide (3 ≤ n + 3) && decide ((plusMonate beginn (12 * (n + 3))).toTag = termin.toTag))))
    ((Fristfunktion.rueckwaerts.ende k (letzterKuendigungstag termin).toTag).rechtzeitig erklaerung.toTag)

/-- § 8 Abs 3 Satz 1: ‚für mehr als drei Jahre‘. Genau 36 Monate genügen nicht, 37 genügen. -/
theorem verbraucher_laufzeit_grenze :
    verbraucherKuendigungZulaessig true 36 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ = .nein ∧
    verbraucherKuendigungZulaessig true 37 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ = .ja := by
  decide +kernel

/-- **Zurückrechnung an einem Feiertag** (§ 8 Abs 3, Annahme 1): Für den Termin 1. Dezember 2029 ist der rechnerisch letzte Tag der 1. November 2029
    (Allerheiligen). Am Mittwoch, 31. Oktober, ist die Kündigung rechtzeitig, am 1. November offen, am 2. November verspätet. Zum Monatsende
    (Termin 28. Februar 2030) ist der rechnerisch letzte Tag der 31. Jänner. -/
theorem verbraucher_allerheiligen_offen :
    verbraucherKuendigungZulaessig true 48 ⟨2026, 12, 1⟩ ⟨2029, 12, 1⟩ ⟨2029, 10, 31⟩ = .ja ∧
    verbraucherKuendigungZulaessig true 48 ⟨2026, 12, 1⟩ ⟨2029, 12, 1⟩ ⟨2029, 11, 1⟩ = .offen ∧
    verbraucherKuendigungZulaessig true 48 ⟨2026, 12, 1⟩ ⟨2029, 12, 1⟩ ⟨2029, 11, 2⟩ = .nein ∧
    letzterKuendigungstag ⟨2030, 2, 28⟩ = ⟨2030, 1, 31⟩ ∧ letzterKuendigungstag ⟨2030, 3, 30⟩ = ⟨2030, 2, 28⟩ ∧
    letzterKuendigungstag ⟨2030, 4, 30⟩ = ⟨2030, 3, 31⟩ := by
  decide +kernel

/-! ## Kündigung nach dem Versicherungsfall (§ 96) -/

/-- § 96 Abs 2 Satz 1: Die Kündigung ist nur bis zum Ablauf eines Monats seit dem Abschluss der
    Verhandlungen über die Entschädigung zulässig. `erklaerung` ist der Tag, an dem die Kündigung zugeht
    (RS0122645: Erklärungen innerhalb materiellrechtlicher Fristen müssen zugehen). Endet der Monat an einem
    freien Tag, genügt der nächste Werktag; `offen` nur beim Karfreitag.
    * @key p96/abs1
    * @key p96/abs2/satz1 -/
def kuendigungNachFallZulaessig (abschlussVerhandlungen erklaerung : Datum)
    (k : Fristkalender := argKalender) : Wertung :=
  (fristEnde k (plusMonate abschlussVerhandlungen 1).toTag).rechtzeitig erklaerung.toTag

/-- § 96 Abs 2 Satz 2: Der Versicherer hat eine Kündigungsfrist von einem Monat einzuhalten: Die
    Kündigung wirkt frühestens einen Monat nach der Erklärung.
    * @key p96/abs2/satz2 -/
def fruehesteWirkungVersicherer (erklaerung : Datum) : Tag := (plusMonate erklaerung 1).toTag

/-- § 96 Abs 2 Satz 3: Der Versicherungsnehmer kann nicht für einen späteren Zeitpunkt als den Schluss
    der laufenden Versicherungsperiode kündigen.
    * @key p96/abs2/satz3 -/
def terminVNZulaessig (termin periodenende : Tag) : Bool := decide (termin ≤ periodenende)

/-! ## Beispiele (Nicht-Leerheit: jeder Status kommt vor) -/

/-- Beispiele zu § 5c: Alle Informationen am 10. Jänner, Vertrag am 5. Jänner; Absendung am
    24. Jänner (14. Tag, ein Samstag) und bis Montag, 26. Jänner, rechtzeitig, am 27. Jänner verfristet; fehlende Informationen: Frist läuft
    nicht; Lebensversicherung 30 Tage; Fernabsatz: ausgeschlossen. -/
example :
    let r : Ruecktritt :=
      { grossrisiko := false, fernabsatzVerbraucher := false, zustandegekommen := ⟨2026, 1, 5⟩, informationenVollstaendig := some ⟨2026, 1, 10⟩,
        abgesendet := ⟨2026, 1, 24⟩ }
    status r = .rechtzeitig ∧ status { r with abgesendet := ⟨2026, 1, 26⟩ } = .rechtzeitig ∧
    status { r with abgesendet := ⟨2026, 1, 27⟩ } = .verfristet ∧
    status { r with informationenVollstaendig := none, abgesendet := ⟨2027, 6, 1⟩ } = .fristLaeuftNicht ∧
    status { r with lebensversicherung := true, abgesendet := ⟨2026, 2, 9⟩ } = .rechtzeitig ∧
    status { r with grossrisiko := true } = .ausgeschlossen ∧
    status { r with fernabsatzVerbraucher := true } = .nachFagg ∧
    moeglich (status { r with fernabsatzVerbraucher := true }) = .offen ∧
    status { r with fernabsatzVerbraucher := true, lebensversicherung := true } = .rechtzeitig ∧
    status { r with grossrisiko := true, fernabsatzVerbraucher := true } = .ausgeschlossen ∧
    status { r with scheinMitBelehrung := some ⟨2026, 1, 10⟩, abgesendet := ⟨2026, 2, 11⟩ } = .verfristet ∧
    status { r with scheinMitBelehrung := some ⟨2026, 1, 20⟩, abgesendet := ⟨2026, 1, 27⟩ } = .verfristet := by
  decide +kernel

/-- **Fristende am Wochenende** (§ 5c Abs 1): Alle Informationen am 10. Oktober 2026, der 14. Tag ist Samstag, der
    24. Oktober, und Montag, der 26., ist Nationalfeiertag; die Absendung am Dienstag, 27. Oktober, ist noch rechtzeitig, am 28.
    nicht mehr. Fällt der 14. Tag auf den
    Karfreitag (Informationen am 12. März 2027, Ende am 26. März), sind Ostermontag und Dienstag (29. und 30. März) offen. -/
example :
    let r : Ruecktritt :=
      { grossrisiko := false, fernabsatzVerbraucher := false, zustandegekommen := ⟨2026, 10, 5⟩, informationenVollstaendig := some ⟨2026, 10, 10⟩,
        abgesendet := ⟨2026, 10, 27⟩ }
    let kf : Ruecktritt :=
      { grossrisiko := false, fernabsatzVerbraucher := false, zustandegekommen := ⟨2027, 3, 1⟩, informationenVollstaendig := some ⟨2027, 3, 12⟩,
        abgesendet := ⟨2027, 3, 29⟩ }
    status r = .rechtzeitig ∧ status { r with abgesendet := ⟨2026, 10, 28⟩ } = .verfristet ∧
    status kf = .offen ∧ moeglich (status kf) = .offen ∧ status { kf with abgesendet := ⟨2027, 3, 26⟩ } = .rechtzeitig ∧
    status { kf with abgesendet := ⟨2027, 3, 30⟩ } = .offen ∧
    status { kf with abgesendet := ⟨2027, 3, 31⟩ } = .verfristet ∧
    erloschen { kf with scheinMitBelehrung := some ⟨2027, 2, 26⟩ } = .offen ∧
    status { kf with informationenVollstaendig := none, scheinMitBelehrung := some ⟨2027, 2, 26⟩ } = .offen ∧
    status { kf with informationenVollstaendig := some ⟨2027, 3, 1⟩, scheinMitBelehrung := some ⟨2027, 2, 26⟩ } = .verfristet ∧
    kuendigungNachFallZulaessig ⟨2027, 2, 26⟩ ⟨2027, 3, 29⟩ = .offen := by
  decide +kernel

/-- **Erlöschen nach Abs 5 am Wochenende:** Schein mit Belehrung am 10. September 2026, der Monat endet am Samstag, 10. Oktober: Die Erklärung am
    Montag, 12. Oktober, ist noch nicht erloschen, am Dienstag, 13. Oktober, ist das Recht erloschen. Endet der Monat am Sonntag (Schein am 7. Februar
    2027, Ende 7. März), gilt dasselbe für den 8. und 9. März. -/
theorem erloschen_wochenende :
    let r : Ruecktritt := { grossrisiko := false, fernabsatzVerbraucher := false, zustandegekommen := ⟨2026, 9, 1⟩, scheinMitBelehrung := some ⟨2026, 9, 10⟩, abgesendet := ⟨2026, 10, 12⟩ }
    erloschen r = .nein ∧ erloschen { r with abgesendet := ⟨2026, 10, 13⟩ } = .ja ∧
    erloschen { r with scheinMitBelehrung := some ⟨2027, 2, 7⟩, abgesendet := ⟨2027, 3, 8⟩ } = .nein ∧
    erloschen { r with scheinMitBelehrung := some ⟨2027, 2, 7⟩, abgesendet := ⟨2027, 3, 9⟩ } = .ja := by
  decide +kernel

/-- **Lebensversicherung im Februar** (§ 5c Abs 5, OGH 7 Ob 83/26w): Schein und Belehrung kommen am 3. Februar 2026, andere Informationen fehlen. Der
    Monat endet am 3. März, die 30 Tage am 5. März: Bis dahin ist der Rücktritt möglich, am 6. März nicht mehr. Bei anderen Versicherungen (14 Tage)
    bleibt es beim 3. März. Im März ist der Monat länger als 30 Tage und zählt allein. -/
theorem leben_februar_dreissig_tage :
    let r : Ruecktritt :=
      { lebensversicherung := true, grossrisiko := false, fernabsatzVerbraucher := false, zustandegekommen := ⟨2026, 1, 20⟩, scheinMitBelehrung := some ⟨2026, 2, 3⟩, abgesendet := ⟨2026, 3, 5⟩ }
    status r = .fristLaeuftNicht ∧ status { r with abgesendet := ⟨2026, 3, 6⟩ } = .verfristet ∧
    erloschen { r with lebensversicherung := false, abgesendet := ⟨2026, 3, 3⟩ } = .nein ∧
    erloschen { r with lebensversicherung := false, abgesendet := ⟨2026, 3, 4⟩ } = .ja ∧
    erloschen { r with scheinMitBelehrung := some ⟨2026, 3, 3⟩, abgesendet := ⟨2026, 4, 3⟩ } = .nein := by
  decide +kernel

/-- Beispiele zu § 8: Verlängerung um ein Jahr ja, um zwei Jahre nein; Kündigungsfrist 2 und 2
    Monate ja, 1 und 3 Monate nein; Verzicht 24 Monate ja, 25 nein. -/
example :
    verlaengerungZulaessig 12 = true ∧ verlaengerungZulaessig 24 = false ∧
    kuendigungsfristZulaessig 2 2 = true ∧ kuendigungsfristZulaessig 1 3 = false ∧
    kuendigungsfristZulaessig 4 4 = false ∧ kuendigungsfristZulaessig 0 0 = false ∧
    verzichtZulaessig 24 = true ∧ verzichtZulaessig 25 = false := by
  decide

/-- Beispiele zu § 8 Abs 3: Vertrag auf 5 Jahre ab 1. März 2026. Kündigung zum 1. März 2029
    (Erklärung am 1. Februar 2029) ja; zum 1. März 2028 (dritter Jahrestag fehlt noch) nein; eine
    Erklärung erst am 15. Februar 2029 für den 1. März 2029 nein; Vertrag auf genau 3 Jahre nein. -/
example :
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ = .ja ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2028, 2, 1⟩ = .nein ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 15⟩ = .nein ∧
    verbraucherKuendigungZulaessig true 36 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ = .nein ∧
    verbraucherKuendigungZulaessig false 60 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ = .nein := by
  decide +kernel

/-- Beispiele zu § 96: Verhandlungen am 10. März abgeschlossen: Kündigung bis 10. April zulässig, am
    11. April nicht; der Versicherer kündigt am 20. März, Wirkung frühestens am 20. April. -/
example :
    kuendigungNachFallZulaessig ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = .ja ∧
    kuendigungNachFallZulaessig ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = .nein ∧
    fruehesteWirkungVersicherer ⟨2026, 3, 20⟩ = tagNr 2026 4 20 ∧
    terminVNZulaessig 100 120 = true ∧ terminVNZulaessig 121 120 = false := by
  decide +kernel

/-- Der Monat endet am Samstag, 10. Oktober 2026 (Verhandlungen am 10. September): Die Kündigung, die am Montag,
    12. Oktober, zugeht, ist noch zulässig, am 13. nicht mehr. -/
example :
    kuendigungNachFallZulaessig ⟨2026, 9, 10⟩ ⟨2026, 10, 12⟩ = .ja ∧
    kuendigungNachFallZulaessig ⟨2026, 9, 10⟩ ⟨2026, 10, 13⟩ = .nein := by
  decide +kernel

/-- Befund (§ 5c Abs 2 und 3): Fehlen die Informationen (oder ist die Belehrung fehlerhaft) und ist
    auch das Recht nicht nach Abs 5 erloschen, so ist das Rücktrittsrecht nie verfristet, sofern es
    nicht nach Abs 7 ausgenommen ist. -/
theorem ohne_belehrung_nie_verfristet (r : Ruecktritt) (h7 : r.ausgenommen = false)
    (hi : r.informationenVollstaendig = none) {k : Fristkalender} (he : erloschen r k = .nein) :
    moeglich (status r k) = .ja := by
  have hg : r.grossrisiko = false := by
    cases h : r.grossrisiko <;> simp_all [Ruecktritt.ausgenommen]
  simp [status, statusNachFrist, hg, h7, he, beginn, hi, moeglich]

/-- Befund (§ 5c Abs 1): Die Rücktrittsfrist beträgt 14 Tage, bei Lebensversicherung 30 Tage. -/
theorem rucktritt_14_oder_30_tage :
    fristTage false = 14 ∧ fristTage true = 30 := by
  decide

/-- Befund (§ 8 Abs 2): Sind die Kündigungsfristen für Versicherungsnehmer und Versicherer
    verschieden, ist die Vereinbarung unzulässig. -/
theorem kuendigungsfrist_unsymmetrisch_unzulaessig (a b : Nat) (h : a ≠ b) :
    kuendigungsfristZulaessig a b = false := by
  simp [kuendigungsfristZulaessig, h]

/-- Befund (§ 8 Abs 3): Ein Verbraucher kann nicht zu einem Termin kündigen, der vor dem dritten
    Jahrestag des Versicherungsbeginns liegt (hier mit dem Beispiel eines Vertrags auf 5 Jahre ab
    dem 1. März 2026: Termine in den ersten drei Jahren sind unzulässig). -/
theorem verbraucher_nicht_vor_drei_jahren :
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 1, 4⟩ = .nein ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2028, 1, 3⟩ = .nein ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 1, 3⟩ = .ja ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2030, 3, 1⟩ ⟨2030, 1, 3⟩ = .ja := by
  decide +kernel

/-- Befund (§ 96 Abs 2 Satz 1): Eine zulässige Kündigung bleibt zulässig, wenn sie früher erklärt wird. -/
theorem kuendigung_fall_monoton {k : Fristkalender} (verh e1 e2 : Datum) (h : e1.toTag ≤ e2.toTag)
    (hz : kuendigungNachFallZulaessig verh e2 k = .ja) :
    kuendigungNachFallZulaessig verh e1 k = .ja :=
  Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
    (Nat.le_trans h (Grundlagen.Fristende.le_frueh_of_rechtzeitig_ja _ _ hz))

/-! ## Schnittstelle für offene Ausgänge: Die offene Größe ist die Notifikation des Karfreitags (`Fristkalender.karfreitagNotifiziert`) -/

/-- Ein offener Status wird durch jeden Status verfeinert. -/
instance : Verfeinerbar Status := Verfeinerbar.flach Status.offen

/-- Ist die Rechtzeitigkeit bei offener Notifikation offen, ist sie ohne den Karfreitag `nein`, mit ihm `ja`. -/
theorem rechtzeitig_offen_entschieden (r : Regel) (k : Fristkalender) (t tag : Tag)
    (h : (r.ende { k with karfreitagNotifiziert := .offen } t).rechtzeitig tag = .offen) :
    (r.ende { k with karfreitagNotifiziert := .ja } t).rechtzeitig tag = .ja ∧
    (r.ende { k with karfreitagNotifiziert := .nein } t).rechtzeitig tag = .nein := by
  obtain ⟨a1, a2, h1, h2, e1, e2, hne⟩ := (offen_gdw wertung_maximal (Grundlagen.Fristende.rechtzeitig_monoton r k t tag)
    (Grundlagen.Fristende.rechtzeitig_exakt r k t tag) Wertung.offen).1 (fun hn => hn h)
  have hja := Grundlagen.Fristende.rechtzeitig_monoton r k t tag .offen .ja (Or.inl rfl)
  have hnein := Grundlagen.Fristende.rechtzeitig_monoton r k t tag .offen .nein (Or.inl rfl)
  have hf := Grundlagen.Fristende.ende_frueh_le_spaet r { k with karfreitagNotifiziert := .offen } t
  have key : ∀ w : Wertung, (r.ende { k with karfreitagNotifiziert := w } t) =
      (match w with
       | .ja => Ende.am (r.verschiebe k true t)
       | .nein => Ende.am (r.verschiebe k false t)
       | .offen => Ende.aus (r.verschiebe k false t) (r.verschiebe k true t)) := by
    intro w
    cases w <;> rfl
  simp only [key] at h ⊢
  have hne2 : r.verschiebe k false t ≠ r.verschiebe k true t := by
    intro heq
    rw [Ende.aus, ite_eq_left heq] at h
    simp only [Ende.rechtzeitig, Wertung.ofBool] at h
    cases hd : decide (tag ≤ r.verschiebe k false t) <;> simp [hd] at h
  rw [Ende.aus, ite_eq_right hne2] at h
  simp only [Ende.rechtzeitig] at h
  split at h
  · cases h
  · split at h
    · cases h
    · rename_i h1 h2
      refine ⟨?_, ?_⟩
      · simp [Ende.rechtzeitig, Wertung.ofBool, Nat.le_of_not_lt h2]
      · simp [Ende.rechtzeitig, Wertung.ofBool, h1]

/-- `erloschen` ist monoton in der Notifikation des Karfreitags. -/
theorem erloschen_monoton (r : Ruecktritt) (k : Fristkalender) :
    Monoton (fun w : Wertung => erloschen r { k with karfreitagNotifiziert := w }) := by
  intro a a' h
  unfold erloschen
  cases r.scheinMitBelehrung with
  | none => exact Wertung.verfeinert_refl _
  | some z =>
    have := Grundlagen.Fristende.rechtzeitig_monoton (Regel.zivilrecht) k (erloschenTag r z) r.abgesendet.toTag a a' h
    dsimp only at this
    rcases this with h1 | h1
    · left; simp only [fristEnde]; rw [h1]; rfl
    · right; simp only [fristEnde]; rw [h1]

/-- `statusNachFrist` ist monoton in der Notifikation des Karfreitags. -/
theorem statusNachFrist_monoton (r : Ruecktritt) (k : Fristkalender) :
    Monoton (fun w : Wertung => statusNachFrist r { k with karfreitagNotifiziert := w }) := by
  intro a a' h
  unfold statusNachFrist
  cases beginn r with
  | none => exact Or.inr rfl
  | some b =>
    have := Grundlagen.Fristende.rechtzeitig_monoton (Regel.zivilrecht) k (b + fristTage r.lebensversicherung) r.abgesendet.toTag a a' h
    dsimp only at this
    rcases this with h1 | h1
    · left; simp only [fristEnde]; rw [h1]
    · right; simp only [fristEnde]; rw [h1]

/-- **Monotonie des Status:** Entscheidet man die Notifikation des Karfreitags, verfeinert sich der Status. -/
theorem status_monoton (r : Ruecktritt) (k : Fristkalender) :
    Monoton (fun w : Wertung => status r { k with karfreitagNotifiziert := w }) := by
  intro a a' h
  unfold status
  dsimp only
  by_cases hg : r.grossrisiko = true
  · simp only [hg, ite_true]; exact Or.inr rfl
  by_cases hx : r.ausgenommen = true
  · simp only [hg, hx, ite_true]; exact Or.inr rfl
  simp only [hg, hx]
  have he := erloschen_monoton r k a a' h
  have hs := statusNachFrist_monoton r k a a' h
  dsimp only at he hs
  rcases he with he | he <;> rcases hs with hs | hs <;>
    cases h1 : erloschen r { k with karfreitagNotifiziert := a } <;>
    cases h2 : erloschen r { k with karfreitagNotifiziert := a' } <;>
    cases h3 : statusNachFrist r { k with karfreitagNotifiziert := a } <;>
    simp_all [Verfeinerbar.Verfeinert]
  all_goals by_cases hv : statusNachFrist r { k with karfreitagNotifiziert := a' } = .verfristet <;> simp [hv]

/-- Ist die Notifikation entschieden, ist die Rechtzeitigkeit nie offen. -/
theorem rechtzeitig_entschieden (r : Regel) (k : Fristkalender) (w : Wertung) (hw : w ≠ .offen) (t tag : Tag) :
    (r.ende { k with karfreitagNotifiziert := w } t).rechtzeitig tag ≠ .offen := by
  obtain ⟨x, hx⟩ := Grundlagen.Fristende.ende_entschieden r { k with karfreitagNotifiziert := w } t hw
  rw [hx]
  simp only [Ende.rechtzeitig, Wertung.ofBool]
  cases decide (tag ≤ x) <;> simp

/-- Ist die Notifikation entschieden, ist der Status nie offen. -/
theorem status_entschieden (r : Ruecktritt) (k : Fristkalender) (w : Wertung) (hw : w ≠ .offen) :
    status r { k with karfreitagNotifiziert := w } ≠ .offen := by
  have he : erloschen r { k with karfreitagNotifiziert := w } ≠ .offen := by
    unfold erloschen
    cases r.scheinMitBelehrung with
    | none => simp
    | some z =>
      have := rechtzeitig_entschieden (Regel.zivilrecht) k w hw (erloschenTag r z) r.abgesendet.toTag
      simp only [fristEnde]
      intro h
      apply this
      revert h
      cases (Regel.zivilrecht.ende { k with karfreitagNotifiziert := w } (erloschenTag r z)).rechtzeitig r.abgesendet.toTag <;>
        simp [Wertung.nicht]
  have hs : statusNachFrist r { k with karfreitagNotifiziert := w } ≠ .offen := by
    unfold statusNachFrist
    cases beginn r with
    | none => simp
    | some b =>
      have := rechtzeitig_entschieden (Regel.zivilrecht) k w hw (b + fristTage r.lebensversicherung) r.abgesendet.toTag
      simp only [fristEnde]
      cases h : (Regel.zivilrecht.ende { k with karfreitagNotifiziert := w } (b + fristTage r.lebensversicherung)).rechtzeitig r.abgesendet.toTag <;>
        simp_all
  unfold status
  split
  · simp
  split
  · simp
  cases h : erloschen r { k with karfreitagNotifiziert := w } <;> simp_all

/-- **Exaktheit des offenen Status:** Ist der Status offen, gibt es zwei Entscheidungen der Notifikation mit verschiedenen entschiedenen Status. -/
theorem status_exakt (r : Ruecktritt) (k : Fristkalender) :
    Exakt (fun w : Wertung => status r { k with karfreitagNotifiziert := w }) := by
  intro w hnot
  have hoff : status r { k with karfreitagNotifiziert := w } = .offen := Classical.byContradiction hnot
  have hw : w = .offen := Classical.byContradiction fun hne => status_entschieden r k w hne hoff
  subst hw
  refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, status_entschieden r k .ja (by simp),
    status_entschieden r k .nein (by simp), ?_⟩
  have hsja := status_entschieden r k .ja (by simp)
  suffices hne : status r { k with karfreitagNotifiziert := .ja } ≠ status r { k with karfreitagNotifiziert := .nein } by
    rintro (h | h)
    · exact hsja h
    · exact hne h
  have hg : r.grossrisiko = false := by
    cases h : r.grossrisiko with
    | false => rfl
    | true => simp [status, h] at hoff
  have hx : r.ausgenommen = false := by
    cases h : r.ausgenommen with
    | false => rfl
    | true => simp [status, hg, h] at hoff
  -- die Frist nach Abs 2, wenn sie offen ist
  have hfrist : statusNachFrist r { k with karfreitagNotifiziert := .offen } = .offen →
      statusNachFrist r { k with karfreitagNotifiziert := .ja } = .rechtzeitig ∧
      statusNachFrist r { k with karfreitagNotifiziert := .nein } = .verfristet := by
    intro h
    unfold statusNachFrist at h ⊢
    cases hb : beginn r with
    | none => rw [hb] at h; cases h
    | some b =>
      rw [hb] at h
      simp only [fristEnde] at h ⊢
      have ho : (Regel.zivilrecht.ende { k with karfreitagNotifiziert := .offen } (b + fristTage r.lebensversicherung)).rechtzeitig
          r.abgesendet.toTag = .offen := by
        revert h
        cases (Regel.zivilrecht.ende { k with karfreitagNotifiziert := .offen } (b + fristTage r.lebensversicherung)).rechtzeitig
          r.abgesendet.toTag <;> simp
      have := rechtzeitig_offen_entschieden _ _ _ _ ho
      rw [this.1, this.2]
      exact ⟨rfl, rfl⟩
  have hmon := statusNachFrist_monoton r k .offen .ja (Or.inl rfl)
  have hemon1 := erloschen_monoton r k .offen .ja (Or.inl rfl)
  have hemon2 := erloschen_monoton r k .offen .nein (Or.inl rfl)
  dsimp only at hmon hemon1 hemon2
  have hst : ∀ w : Wertung, status r { k with karfreitagNotifiziert := w } =
      (match erloschen r { k with karfreitagNotifiziert := w } with
       | .ja => Status.verfristet
       | .nein => statusNachFrist r { k with karfreitagNotifiziert := w }
       | .offen => if statusNachFrist r { k with karfreitagNotifiziert := w } = .verfristet then .verfristet else .offen) := by
    intro w
    simp only [status, hg, hx, Bool.false_eq_true, ite_false]
  rw [hst] at hoff
  rw [hst, hst]
  cases he : erloschen r { k with karfreitagNotifiziert := .offen } with
  | ja => rw [he] at hoff; cases hoff
  | nein =>
    rw [he] at hoff hemon1 hemon2
    have h1 : erloschen r { k with karfreitagNotifiziert := .ja } = .nein :=
      (hemon1.resolve_left (by simp)).symm
    have h2 : erloschen r { k with karfreitagNotifiziert := .nein } = .nein :=
      (hemon2.resolve_left (by simp)).symm
    have := hfrist hoff
    simp only [h1, h2, this.1, this.2]
    simp
  | offen =>
    rw [he] at hoff
    have hns : statusNachFrist r { k with karfreitagNotifiziert := .offen } ≠ .verfristet := by
      intro h
      simp [h] at hoff
    have hentsch : erloschen r { k with karfreitagNotifiziert := .ja } = .nein ∧
        erloschen r { k with karfreitagNotifiziert := .nein } = .ja := by
      unfold erloschen at he ⊢
      cases hz : r.scheinMitBelehrung with
      | none => rw [hz] at he; cases he
      | some z =>
        rw [hz] at he
        simp only [fristEnde] at he ⊢
        have ho : (Regel.zivilrecht.ende { k with karfreitagNotifiziert := .offen } (erloschenTag r z)).rechtzeitig
            r.abgesendet.toTag = .offen := by
          revert he
          cases (Regel.zivilrecht.ende { k with karfreitagNotifiziert := .offen } (erloschenTag r z)).rechtzeitig
            r.abgesendet.toTag <;> simp [Wertung.nicht]
        have := rechtzeitig_offen_entschieden _ _ _ _ ho
        rw [this.1, this.2]
        exact ⟨rfl, rfl⟩
    have hsja' : statusNachFrist r { k with karfreitagNotifiziert := .ja } ≠ .verfristet := by
      rcases hmon with h | h
      · rw [(hfrist h).1]; simp
      · rw [← h]; exact hns
    simp only [hentsch.1, hentsch.2]
    exact hsja'

end AustrianLawLean.VersVG.Beendigung
