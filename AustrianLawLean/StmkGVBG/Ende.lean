import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GemVBG.Frist
import AustrianLawLean.GemVBG.Endtermin
import AustrianLawLean.StmkGVBG.Dienstverhaeltnis

/-!
# Gemeinde-Vertragsbedienstetengesetz Steiermark (GVBG 1962): Ende des Dienstverhältnisses (§§ 27, 36 Abs 2, 38)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Gemeinde-Vertragsbedienstetengesetz (GVBG, Gesetzesnummer 20001642), Gesamtfassung vom
25. Dezember 2026.

**§ 27 GVBG (LST40027523, in Kraft seit 14. Oktober 2020).** Abs 1: „Der/Dem Vertragsbediensteten gebührt für das
Kalenderjahr, in dem das Dienstverhältnis endet, zum Zeitpunkt der Beendigung des Dienstverhältnisses eine Ersatzleistung als
Abgeltung für den der Dauer der Dienstzeit in diesem Kalenderjahr im Verhältnis zum gesamten Kalenderjahr entsprechenden
Erholungsurlaub. Bereits verbrauchter Erholungsurlaub dieses Kalenderjahres ist auf das aliquote Urlaubsausmaß anzurechnen.“
Abs 3: „Eine Ersatzleistung gebührt nicht, wenn die/der Vertragsbedienstete ohne wichtigen Grund vorzeitig austritt oder in ein
öffentlich-rechtliches Dienstverhältnis zur Gemeinde übernommen wird.“ Abs 4: Zu viel verbrauchter Urlaub ist nicht
zurückzuzahlen, außer bei Beendigung durch „unberechtigten vorzeitigen Austritt“ oder „verschuldete Entlassung“.

**§ 36 Abs 2 GVBG (LST40027539):** „Die Kündigungsfrist hat, wenn sie nach Wochen bemessen ist, mit dem Ablauf einer
Kalenderwoche, wenn sie nach Monaten bemessen ist, mit dem Ablauf eines Kalendermonates zu enden.“

**§ 38 GVBG (LST40027541, in Kraft seit 14. Oktober 2020).** Abs 2: „Der Anspruch auf Abfertigung besteht nicht,“ wenn ein
befristetes Dienstverhältnis durch Zeitablauf endet (Z 1), bei Kündigung durch den Dienstgeber nach § 35 Abs 2 lit. a, c oder e
(Z 2), bei Kündigung durch den Dienstnehmer (Z 3), bei verschuldeter Entlassung (Z 4), bei Entlassung nach § 37 Abs 3 oder 4
(Z 5), beim Austritt ohne wichtigen Grund (Z 6) und bei einverständlicher Auflösung ohne Vereinbarung über die Abfertigung oder
bei unmittelbarer Übernahme in ein anderes öffentliches Dienstverhältnis (Z 7). Abs 3 gibt bei Eigenkündigung eine Abfertigung
zurück: „innerhalb von zwei Jahren“ nach Eheschließung, Geburt, Annahme an Kindes statt oder Übernahme in Pflege (Z 1),
„spätestens drei Monate vor Ablauf eines Karenzurlaubes“ (Z 2) oder während einer Teilzeitbeschäftigung nach dem St. MSchKG
oder dem VKG (Z 3). Abs 4: „Die Abfertigung beträgt nach einer Dauer des Dienstverhältnisses von 3 Jahren das Zweifache,
5 Jahren das Dreifache, 10 Jahren das Vierfache, 15 Jahren das Sechsfache, 20 Jahren das Neunfache, 25 Jahren das Zwölffache
des dem Vertragsbediensteten für den letzten Monat des Dienstverhältnisses gebührenden Monatsentgeltes und der Kinderzulage.“
Abs 6: Beim Tod tritt an die Stelle der Abfertigung ein Sterbekostenbeitrag: „Dieser beträgt die Hälfte der Abfertigung. Hat
das Dienstverhältnis noch nicht drei Jahre gedauert, so beträgt der Sterbekostenbeitrag das Einfache“.

## Geltungsbeginn

§§ 27 und 38 gelten in der hier gelesenen Fassung seit dem 14. Oktober 2020 (§ 43 Abs 17 GVBG, LGBl. Nr. 90/2020); die
Funktionen nehmen das Ende des Dienstverhältnisses als `stichtag` und geben für frühere Tage `none`. Für § 36 Abs 2 nennt das
RIS die Ersterlassung 1962.

## Lesarten

* **Fristende der Kündigung:** Der letzte Tag des Dienstverhältnisses ist der erste Sonntag bzw. Monatsletzte, der nicht vor dem
  Tag des Zugangs plus der Frist liegt (§ 902 Abs 2 ABGB analog). Eine Verschiebung wegen Wochenende findet nicht statt: Das
  Ende des Dienstverhältnisses ist keine Handlung.
* **Jahreslänge:** Der Anteil des Kalenderjahres wird nach Tagen gerechnet (Tage der Dienstzeit durch 365 oder 366).
* **Kein Stichtag für die Abfertigung:** § 38 gilt nach seinem Wortlaut auch für Dienstverhältnisse, die ab 2003 begonnen haben
  (anders § 120 Gem-VBG in Salzburg); § 1 Abs 2 Z 1 BMSVG nimmt Arbeitsverhältnisse zu Gemeinden von der betrieblichen
  Vorsorge aus.
* **Abfertigung unter drei Jahren (Lesart):** Abs 1 gibt die Abfertigung nur „nach Maßgabe der folgenden Bestimmungen“, und die
  Staffel des Abs 4 beginnt „nach einer Dauer des Dienstverhältnisses von 3 Jahren“. Das Modell sagt darum unter 36 Monaten
  `nein`, auch bei den Fällen des Abs 3, die keine eigene Mindestdauer nennen. Der Sterbekostenbeitrag (Abs 6) ist davon nicht
  berührt: Er beträgt unter drei Jahren das Einfache.
* **Konkreter Unterhaltsanspruch (Abs 6):** Der Sterbekostenbeitrag gebührt nur den gesetzlichen Erben, „zu deren Erhaltung der
  Erblasser gesetzlich verpflichtet war“. Die Eingabe ist der konkrete Unterhaltsanspruch im Zeitpunkt des Todes (OGH
  9ObA23/21d), nicht die bloße Stellung als Ehegatte oder Kind.
* **Zwei Jahre (§ 38 Abs 3 Z 1):** Die Kündigung ist eine Erklärung innerhalb einer Frist; ihr Ende an einem freien Tag rückt
  auf den nächsten Werktag (`Grundlagen.Fristende`, `Regel.zivilrecht`).
* **Anteil nach Tagen:** § 26 Abs 5 bemisst beim befristeten Dienstverhältnis Zwölftel je begonnenem Monat; wie sich das zum
  Anteil des § 27 verhält, ist nicht geklärt.

## Spannungen

### Keine Urlaubsersatzleistung beim Austritt ohne wichtigen Grund
**Art:** Unionsrecht

**Wortlaut:** § 27 Abs 3 GVBG „Eine Ersatzleistung gebührt nicht, wenn die/der Vertragsbedienstete ohne wichtigen Grund
vorzeitig austritt oder in ein öffentlich-rechtliches Dienstverhältnis zur Gemeinde übernommen wird.“ (LST40027523)

**Rechtsprechung:** EuGH 25. November 2021, C-233/20 (job-medium), ECLI:EU:C:2021:960: Art. 7 RL 2003/88 in Verbindung mit
Art. 31 Abs. 2 der Charta steht einer nationalen Vorschrift entgegen, »wonach eine Urlaubsersatzleistung für das laufende
letzte Arbeitsjahr nicht gebührt, wenn der Arbeitnehmer bzw. die Arbeitnehmerin das Arbeitsverhältnis ohne wichtigen Grund
vorzeitig einseitig beendet.« Das Urteil betrifft das UrlG; die Übertragung auf § 27 Abs 3 ist **Anwendung**.

Der OGH wendet § 10 Abs 2 UrlG »(nur) insoweit unangewendet« an, als eine Urlaubsersatzleistung auf Grundlage des
unionsrechtlichen Mindesturlaubs von vier Wochen gebührt (RS0133974, OGH 8 ObA 95/21k, ECLI:AT:OGH0002:2022:RS0133974).

**Modell:** `ersatzJahr` gibt beim Austritt ohne wichtigen Grund den Ausgang `unionsrechtOffen`, nicht `keine`. Die Lesart
nach RS0133974 rechnet `ersatzAustrittMindest` (vier Wochendienstzeiten, anteilig); die Übertragung vom UrlG auf § 27 Abs 3
GVBG ist eine **Analogie**. `stmk_austritt_mindest` zeigt die Rechnung an einem Beispiel; nach dem Wortlaut wäre es nichts.

## Rechtsprechung

* **OGH 29. 4. 2021, 9ObA23/21d** (außerordentliche Revision zurückgewiesen, `ECLI:AT:OGH0002:2021:009OBA00023.21D.0429.000`),
  zu § 38 Abs 6: Nach der zur vergleichbaren Bestimmung des § 23 Abs 6 AngG ergangenen Rechtsprechung (RS0028716) hat der
  gesetzliche Erbe den Anspruch nur, »wenn er tatsächlich einen konkreten Unterhaltsanspruch im Zeitpunkt des Todes des
  Erblassers hatte«. Die allgemeine Beitragspflicht der Ehegatten nach § 94 Abs 1 ABGB genügt nicht.
* **OLG Graz 3. 6. 2026, 6Ra21/26v** (Berufungsurteil, `ECLI:AT:OLG0639:2026:0060RA00021.26V.0603.000`; Rechtskraft nicht
  geprüft), zu § 38 Abs 2 Z 7: Bei einvernehmlicher Auflösung braucht es eine Vereinbarung über die Abfertigung, die nach dem
  Urteil vor dem vereinbarten Ende des Dienstverhältnisses zustande kommen muss. Die Eingabe `abfertigungVereinbart` meint eine
  solche Vereinbarung.
* **OGH 27. 2. 2019, 9ObA121/18m** (außerordentliche Revision zurückgewiesen,
  `ECLI:AT:OGH0002:2019:009OBA00121.18M.0227.000`, zu einem 2016 beendeten Dienstverhältnis): § 38 gilt zwingend; eine
  betriebliche Übung erweitert die Bemessungsgrundlage der Abfertigung nicht.
* Abfrage (RIS, 25. 12. 2026), Entscheidungstexte der Justiz zu ‚Gemeinde-Vertragsbedienstetengesetz‘ und
  ‚Gemeindevertragsbedienstetengesetz‘, jeweils mit ‚Abfertigung‘ (je 10 Treffer), ‚Urlaub‘ (4 und 6), ‚Urlaubsentschädigung‘
  (2 und 3), ‚Urlaubsersatzleistung‘ (3 und 1), ‚Dienstverhinderung‘ (1 und 4) und ‚Entgeltfortzahlung‘ (keine). Die Treffer
  betreffen auch Gesetze anderer Länder; gelesen wurden nur einzelne (die oben genannten und jene in den Nachbarmodulen).
  Rechtssätze der Justiz, des VwGH und des VfGH zu ‚Abfertigung‘ und ‚Urlaub‘: keine Treffer. Zum unberechtigten Austritt
  Justiz-Rechtssätze zu ‚C-233/20‘: RS0133974 und RS0133122 (zum UrlG, siehe Spannungen).

## Befunde

* **Endtermin (`stmk_endtermin_nach_frist_beispiele`):** In den Beispielen endet die Kündigung am Ende der Kalenderwoche bzw.
  des Kalendermonats nach Ablauf der Frist.
* **Abfertigung nie kleiner mit der Dauer (`stmk_abfertigung_monoton`):** Die Vielfachen steigen mit der Dauer.
* **Drei Jahre (`stmk_abfertigung_drei_jahre`):** Unter 36 Monaten gibt das Modell keine Abfertigung (Lesart).
* **Übernahme schließt aus (`stmk_abfertigung_uebernahme`):** Wer unmittelbar in ein anderes öffentliches Dienstverhältnis
  übernommen wird, hat keinen Anspruch, außer bei Eigenkündigung mit einem Tatbestand des Abs 3 (dieser gilt „Abweichend vom
  Abs. 2“) und beim Tod (Abs 6).

## Nicht modelliert

* § 38 Abs 5 und 5a (Zurechnung früherer Dienstzeiten: Eingabe als zugerechnete Dauer) und die Gewährung des
  Sterbekostenbeitrags an andere Personen (Abs 6 letzter Satz, Ermessen). Ob ein konkreter Unterhaltsanspruch besteht
  (§ 94 Abs 2 ABGB und die übrigen familienrechtlichen Vorschriften), ist Eingabe.
* § 27 Abs 5 (Ersatzleistung für Vorjahre; ob Abs 3 sie ausschließt, sagt der Text nicht).
* § 1b (eingetragene Partnerinnen und Partner bei § 38 Abs 3 Z 1: Teil der Eingabe) und § 39 (Sonderverträge).
* § 1 Abs 7: Sinngemäß gelten die in § 305 Abs 1 Z 6 und 7 Stmk L-DBR genannten Gesetze, das Steiermärkische
  Landesvertragsbedienstetengesetz 1974 (LGBl Nr 125, idF LGBl Nr 22/2002) und das als Landesgesetz geltende
  Vertragsbedienstetengesetz 1948 (idF LGBl Nr 52/2002). Ob sich daraus für die modellierten Regeln etwas ergibt, ist nicht
  geprüft.
* § 27 Abs 2 letzter Satz und Abs 6 (maßgebliches Beschäftigungsausmaß) und Abs 7 (Erben).
* Ob eine Kündigung wirksam ist (§ 35 mit § 33 Abs 3 GVBG: Form und Grund) und der besondere Kündigungsschutz
  (Mutter- und Väterschutz, Arbeitsplatz-Sicherungsgesetz, Behinderteneinstellungsgesetz, Personalvertretung).
* § 1 Abs 1 GVBG: Die Städte mit eigenem Statut sind ausgenommen (Annahme: eine andere steirische Gemeinde).
* § 36 Abs 3 und § 37 Abs 3 bis 5 stehen in `StmkGVBG.Aufloesung`; die Entlassungsgründe des § 37 Abs 2 sind Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 36 Abs 2, 38 GVBG (Steiermark) | `stmk_abfertigung_monoton`, `stmk_abfertigung_uebernahme`, `stmk_zwei_jahre_grenze`

namespace AustrianLawLean.StmkGVBG.Ende

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemVBG
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-- Erster Tag, für den die §§ 27 und 38 in der gelesenen Fassung gelten. -/
def geltungsbeginn : Datum := ⟨2020, 10, 14⟩

/-- Art der Beendigung, soweit §§ 27 und 38 an sie anknüpfen. -/
inductive Beendigung where
  /-- Befristetes Dienstverhältnis endet durch Zeitablauf (§ 34). -/
  | zeitablauf
  /-- Kündigung durch den Dienstgeber; `litACE`: aus einem Grund nach § 35 Abs 2 lit. a, c oder e. -/
  | kuendigungDienstgeber (litACE : Bool)
  /-- Kündigung durch die oder den Vertragsbediensteten. -/
  | kuendigungDienstnehmer
  /-- Entlassung nach § 37 Abs 2; `verschuldet`: ein Verschulden trifft den Dienstnehmer. -/
  | entlassung (verschuldet : Bool)
  /-- Beendigung nach § 37 Abs 3 oder 4 (Amtsverlust, Staatsbürgerschaft). -/
  | verlust
  /-- Vorzeitiger Austritt; `wichtigerGrund` nach § 37 Abs 5. -/
  | austritt (wichtigerGrund : Bool)
  /-- Einvernehmliche Auflösung; `abfertigungVereinbart`. -/
  | einvernehmlich (abfertigungVereinbart : Bool)
  /-- Ende nach § 24 Abs 9 (lange Dienstverhinderung); § 38 Abs 2 schließt es nicht aus. -/
  | verhinderung
  /-- Tod. -/
  | tod
  deriving DecidableEq, Repr

/-- § 38 Abs 3 Z 1: Kündigung innerhalb von zwei Jahren nach dem Ereignis (Eheschließung, Geburt, Annahme, Übernahme in
Pflege), der letzte Tag der zwei Jahre zählt mit und rückt von einem freien Tag auf den nächsten Werktag. Ein Ereignis
vor 2000 rechnet das Modell nicht (`offen`). -/
def innerhalbZweiJahre (ereignis kuendigung : Datum) : Wertung :=
  if Datum.lt ereignis ⟨2000, 1, 1⟩ then .offen
  else if Datum.lt kuendigung ereignis then .nein
  else (Regel.zivilrecht.ende (argKalender .offen) (Datum.plusJahre ereignis 2).toTag).rechtzeitig kuendigung.toTag

/-- § 38 Abs 3 Z 2: Kündigung spätestens drei Monate vor Ablauf des Karenzurlaubes (`karenzEnde`: letzter Tag). Liegen die drei
Monate genau einen Tag über dem Ende, ist die Zählweise offen; ebenso am Sonntag oder Montag, wenn ein Samstag oder Sonntag
unmittelbar davor noch rechtzeitig war (offene Lesart zur Verschiebung einer rückwärts gerechneten Frist). -/
def rechtzeitigVorKarenzEnde (kuendigung karenzEnde : Datum) : Wertung :=
  let e := Datum.plusMonate kuendigung 3
  if Datum.le e karenzEnde then .ja
  else if e = Datum.folgetag karenzEnde then .offen
  else if Datum.wochentag kuendigung = 6 ∧ Datum.le (Datum.plusMonate (Datum.vortag kuendigung) 3) karenzEnde = true then .offen
  else if Datum.wochentag kuendigung = 0 ∧
      Datum.le (Datum.plusMonate (Datum.vortag (Datum.vortag kuendigung)) 3) karenzEnde = true then .offen
  else .nein

/-- § 38 Abs 2 und 3: Besteht der Anspruch auf Abfertigung dem Grunde nach? `sonder` ist, ob ein Tatbestand des Abs 3 erfüllt
ist (nur bei Eigenkündigung maßgeblich), `uebernahme` die unmittelbare Übernahme in ein anderes öffentliches Dienstverhältnis
nach Abs 2 Z 7 letzter Halbsatz. Abs 3 gilt „Abweichend vom Abs. 2“, also auch gegen Z 7: bei Eigenkündigung entscheidet
`sonder`. `dienstMonate` ist die (nach Abs 5 zugerechnete) Dauer in vollen Monaten: Unter drei Jahren besteht kein Anspruch
(Lesart zu Abs 1 und 4, siehe Lesarten). Der Tod ist Fall des Abs 6 (Sterbekostenbeitrag, `sterbekostenbeitragHalbe`). `none`
vor dem Geltungsbeginn und beim Tod. -/
def abfertigungDemGrunde (stichtag : Datum) (dienstMonate : Nat) (b : Beendigung) (sonder : Wertung) (uebernahme : Bool) :
    Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else if b = .tod then none
  else if dienstMonate < 36 then some .nein
  else match b with
    | .tod => none
    | .kuendigungDienstnehmer => some sonder
    | b => if uebernahme then some .nein else match b with
      | .tod => none
      | .kuendigungDienstnehmer => some sonder
      | .zeitablauf => some .nein
      | .kuendigungDienstgeber litACE => some (if litACE then .nein else .ja)
      | .entlassung v => some (if v then .nein else .ja)
      | .verlust => some .nein
      | .austritt g => some (if g then .ja else .nein)
      | .einvernehmlich v => some (if v then .ja else .nein)
      | .verhinderung => some .ja

/-- § 38 Abs 4: Vielfaches des letzten Monatsentgelts samt Kinderzulage nach der (zugerechneten) Dauer in vollen Monaten.
Unter drei Jahren bestimmt der Text keine Höhe (`none`). -/
def vielfaches (dienstMonate : Nat) : Option Nat :=
  if dienstMonate < 36 then none
  else if dienstMonate < 60 then some 2
  else if dienstMonate < 120 then some 3
  else if dienstMonate < 180 then some 4
  else if dienstMonate < 240 then some 6
  else if dienstMonate < 300 then some 9
  else some 12

/-- § 38 Abs 4: Abfertigung in Cent. -/
def abfertigungCent (dienstMonate entgeltCent kinderzulageCent : Nat) : Option Nat :=
  (vielfaches dienstMonate).map (· * (entgeltCent + kinderzulageCent))

/-- § 38 Abs 6: Sterbekostenbeitrag in halben Monatsentgelten (mit Kinderzulage): die Hälfte der Abfertigung, unter drei Jahren
das Einfache. `konkreterUnterhaltsanspruch`: Ein gesetzlicher Erbe hatte im Zeitpunkt des Todes tatsächlich einen konkreten
Unterhaltsanspruch gegen den Erblasser (OGH 9ObA23/21d; die allgemeine Beitragspflicht nach § 94 Abs 1 ABGB genügt nicht).
Nur ihm gebührt der Beitrag, sonst kann er anderen gewährt werden (Ermessen: `none`). `none` auch vor dem Geltungsbeginn. -/
def sterbekostenbeitragHalbe (stichtag : Datum) (dienstMonate : Nat) (konkreterUnterhaltsanspruch : Bool) : Option Nat :=
  if Datum.lt stichtag geltungsbeginn then none
  else if konkreterUnterhaltsanspruch = false then none
  else some (match vielfaches dienstMonate with
    | some v => v
    | none => 2)

/-- Ausgang der Ersatzleistung für das Jahr, in dem das Dienstverhältnis endet. -/
inductive Ersatz where
  /-- Keine Ersatzleistung (Übernahme in ein öffentlich-rechtliches Dienstverhältnis zur Gemeinde). -/
  | keine
  /-- Austritt ohne wichtigen Grund (§ 27 Abs 3) oder Amtsverlust (§ 37 Abs 3, 4): nach dem Wortlaut keine, unionsrechtlich
  offen. -/
  | unionsrechtOffen
  /-- Anteil am Urlaub des Jahres: Stunden mal `zaehler`/`nenner` der Bemessungsbasis. -/
  | anteil (zaehler nenner : Nat)
  deriving DecidableEq, Repr

/-- § 27 Abs 1 bis 3: Ersatzleistung für das laufende Jahr. `diensttage` sind die Tage der Dienstzeit im Kalenderjahr,
`jahrestage` 365 oder 366, `jahresStunden` das volle Ausmaß, `verbraucht` die verbrauchten Stunden. Der Anteil an der
Bemessungsbasis (Abs 2) ist das aliquote Ausmaß minus Verbrauch durch das volle Ausmaß, nie unter null. `none` vor dem
Geltungsbeginn. Beim Amtsverlust und Staatsbürgerschaftsverlust ist „jeder Anspruch des Vertragsbediensteten aus dem
Dienstvertrag als erloschen“ (§ 37 Abs 3, 4; LST40027540). -/
def ersatzJahr (stichtag : Datum) (b : Beendigung) (uebernahmeGemeinde : Bool)
    (jahresStunden verbraucht diensttage jahrestage : Nat) : Option Ersatz :=
  if Datum.lt stichtag geltungsbeginn then none
  else some <|
    if uebernahmeGemeinde then .keine
    else match b with
      | .austritt false => .unionsrechtOffen
      | .verlust => .unionsrechtOffen
      | _ => .anteil (jahresStunden * min diensttage jahrestage - verbraucht * jahrestage) (jahresStunden * jahrestage)

/-- Lesart nach RS0133974 (Analogie, zum UrlG ergangen): Ersatz beim Austritt ohne wichtigen Grund für den anteiligen
Mindesturlaub von vier Wochendienstzeiten, abzüglich des Verbrauchs, als Stunden mal `jahrestage` (Zähler) durch `jahrestage`
(Nenner). -/
def ersatzAustrittMindest (wochenStunden verbraucht diensttage jahrestage : Nat) : Nat × Nat :=
  (4 * wochenStunden * diensttage - verbraucht * jahrestage, jahrestage)

/-- § 27 Abs 4: Muss zu viel verbrauchter Urlaub zurückgezahlt werden? Nur bei unberechtigtem Austritt oder verschuldeter
Entlassung. `none` vor dem Geltungsbeginn. -/
def rueckzahlung (stichtag : Datum) (b : Beendigung) : Option Bool :=
  if Datum.lt stichtag geltungsbeginn then none
  else some (match b with
    | .austritt false => true
    | .entlassung true => true
    | _ => false)

/-- § 36 Abs 1 und 2: letzter Tag des Dienstverhältnisses bei einer Kündigung, die am Tag `zugang` zugeht. Setzt eine
wirksame Kündigung voraus (§ 35 mit § 33 Abs 3); besonderer Kündigungsschutz wird nicht geprüft. Bei der
zugerechneten Dauer `dienstMonate` (die Frist aus `StmkGVBG.Dienstverhaeltnis.kuendigungsfrist`). -/
def endtermin (zugang : Datum) (dienstMonate : Nat) : Datum :=
  GemVBG.endterminDerFrist zugang (StmkGVBG.Dienstverhaeltnis.kuendigungsfrist dienstMonate)

/-! ## Sätze -/

/-- Grenze beidseitig (§ 38 Abs 4): unter 3 Jahren keine Höhe, dann 2, 3, 4, 6, 9 und 12 Monatsentgelte. -/
theorem stmk_vielfaches_grenzen :
    vielfaches 35 = none ∧ vielfaches 36 = some 2 ∧ vielfaches 59 = some 2 ∧ vielfaches 60 = some 3 ∧
    vielfaches 119 = some 3 ∧ vielfaches 120 = some 4 ∧ vielfaches 179 = some 4 ∧ vielfaches 180 = some 6 ∧
    vielfaches 239 = some 6 ∧ vielfaches 240 = some 9 ∧ vielfaches 299 = some 9 ∧ vielfaches 300 = some 12 := by
  decide

/-- Die Vielfachen der Abfertigung werden mit der Dauer nie kleiner (ohne Höhe zählt als null). -/
theorem stmk_abfertigung_monoton (a b : Nat) (h : a ≤ b) : (vielfaches a).getD 0 ≤ (vielfaches b).getD 0 := by
  unfold vielfaches
  repeat' (first | split)
  all_goals (simp only [Option.getD] <;> omega)

/-- Beispiel: Anwendung der Monotonie. -/
example : (vielfaches 40).getD 0 ≤ (vielfaches 200).getD 0 := stmk_abfertigung_monoton 40 200 (by decide)

/-- § 38 Abs 3 gegen Abs 2 Z 3: Bei Eigenkündigung nach mindestens drei Jahren ohne Übernahme entscheidet allein der
Tatbestand des Abs 3. -/
theorem stmk_abfertigung_eigenkuendigung (m : Nat) (hm : 36 ≤ m) (s : Wertung) :
    abfertigungDemGrunde ⟨2027, 1, 1⟩ m .kuendigungDienstnehmer s false = some s := by
  have h : Datum.lt ⟨2027, 1, 1⟩ geltungsbeginn = false := by decide
  have hm' : ¬ m < 36 := by omega
  simp [abfertigungDemGrunde, h, hm']

/-- § 38 Abs 2 Z 7: Die unmittelbare Übernahme schließt bei jeder Art der Beendigung außer dem Tod und der Eigenkündigung
(Abs 3) aus. -/
theorem stmk_abfertigung_uebernahme (m : Nat) (b : Beendigung) (s : Wertung) (hb : b ≠ .tod) (hk : b ≠ .kuendigungDienstnehmer) :
    abfertigungDemGrunde ⟨2027, 1, 1⟩ m b s true = some .nein := by
  have h : Datum.lt ⟨2027, 1, 1⟩ geltungsbeginn = false := by decide
  by_cases hm : m < 36
  · simp [abfertigungDemGrunde, h, hb, hm]
  · cases b <;> simp_all [abfertigungDemGrunde]

/-- Beispiel: § 38 Abs 2: Zeitablauf, lit. a/c/e, verschuldete Entlassung, unbegründeter Austritt und einvernehmliche
Auflösung ohne Vereinbarung schließen aus; andere Gründe nicht; beim Tod gilt Abs 6. -/
example :
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 .zeitablauf .ja false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 (.kuendigungDienstgeber true) .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 (.kuendigungDienstgeber false) .nein false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 (.entlassung true) .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 (.entlassung false) .nein false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 .verlust .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 (.austritt true) .nein false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 (.austritt false) .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 (.einvernehmlich true) .nein false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 (.einvernehmlich true) .nein true = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 (.kuendigungDienstgeber false) .nein true = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 (.einvernehmlich false) .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 .kuendigungDienstnehmer .ja true = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 .kuendigungDienstnehmer .nein true = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 .verhinderung .nein false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 .tod .nein false = none ∧
    abfertigungDemGrunde ⟨2020, 10, 13⟩ 120 .zeitablauf .nein false = none := by
  decide

/-- Grenze beidseitig (§ 38 Abs 1 und 4): Nach 35 Monaten kein Anspruch, auch wenn die Art der Beendigung ihn zuließe; nach
36 Monaten besteht er. Beim Tod bleibt es beim Sterbekostenbeitrag. -/
theorem stmk_abfertigung_drei_jahre :
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 35 (.kuendigungDienstgeber false) .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 36 (.kuendigungDienstgeber false) .nein false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 35 .kuendigungDienstnehmer .ja false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 36 .kuendigungDienstnehmer .ja false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 35 .verhinderung .nein false = some .nein ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 35 .tod .nein false = none := by
  decide

/-- Beispiel: Anwendung beider Sätze nach zehn Jahren. -/
example : abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 .kuendigungDienstnehmer .ja false = some .ja ∧
    abfertigungDemGrunde ⟨2027, 1, 1⟩ 120 .zeitablauf .nein true = some .nein :=
  ⟨stmk_abfertigung_eigenkuendigung 120 (by decide) .ja,
   stmk_abfertigung_uebernahme 120 .zeitablauf .nein (by decide) (by decide)⟩

/-- Beispiel: 2 500 Euro Entgelt und 100 Euro Kinderzulage nach zehn Jahren: 10 400 Euro. -/
example : abfertigungCent 120 250000 10000 = some 1040000 := by decide

/-- Grenze beidseitig (§ 38 Abs 3 Z 1): Geburt am 29. Februar 2028, Kündigung am 28. Februar 2030 noch innerhalb der zwei
Jahre, am 1. März 2030 nicht mehr; vor dem Ereignis nie. Ereignis am 8. Jänner 2026: der zweite Jahrestag ist ein Samstag,
Montag, 10. Jänner 2028, ist rechtzeitig. -/
theorem stmk_zwei_jahre_grenze :
    innerhalbZweiJahre ⟨2028, 2, 29⟩ ⟨2030, 2, 28⟩ = .ja ∧ innerhalbZweiJahre ⟨2028, 2, 29⟩ ⟨2030, 3, 1⟩ = .nein ∧
    innerhalbZweiJahre ⟨2028, 2, 29⟩ ⟨2028, 2, 28⟩ = .nein ∧ innerhalbZweiJahre ⟨2026, 1, 8⟩ ⟨2028, 1, 10⟩ = .ja ∧
    innerhalbZweiJahre ⟨2026, 1, 8⟩ ⟨2028, 1, 11⟩ = .nein := by
  decide +kernel

/-- Grenze beidseitig (§ 38 Abs 3 Z 2): Karenz endet am 31. Oktober 2027: Kündigung am 31. Juli (ein Samstag) rechtzeitig, am
1. August offen (drei Monate danach ist der 1. November), am Montag, 2. August, offen (Verschiebung vom Wochenende), am
3. August verspätet. -/
theorem stmk_karenz_grenze :
    rechtzeitigVorKarenzEnde ⟨2027, 7, 31⟩ ⟨2027, 10, 31⟩ = .ja ∧
    rechtzeitigVorKarenzEnde ⟨2027, 8, 1⟩ ⟨2027, 10, 31⟩ = .offen ∧
    rechtzeitigVorKarenzEnde ⟨2027, 8, 2⟩ ⟨2027, 10, 31⟩ = .offen ∧
    rechtzeitigVorKarenzEnde ⟨2027, 8, 3⟩ ⟨2027, 10, 31⟩ = .nein := by
  decide

/-- Grenze (§ 38 Abs 6): unter drei Jahren ein Monatsentgelt (zwei Halbe), ab drei Jahren die Hälfte der Abfertigung. -/
theorem stmk_sterbekosten :
    sterbekostenbeitragHalbe ⟨2027, 1, 1⟩ 35 true = some 2 ∧ sterbekostenbeitragHalbe ⟨2027, 1, 1⟩ 36 true = some 2 ∧
    sterbekostenbeitragHalbe ⟨2027, 1, 1⟩ 60 true = some 3 ∧ sterbekostenbeitragHalbe ⟨2027, 1, 1⟩ 300 true = some 12 ∧
    sterbekostenbeitragHalbe ⟨2027, 1, 1⟩ 60 false = none ∧
    sterbekostenbeitragHalbe ⟨2020, 10, 14⟩ 60 true = some 3 ∧ sterbekostenbeitragHalbe ⟨2020, 10, 13⟩ 60 true = none := by
  decide

/-- Beispiel (§ 27): 200 Stunden, Ende am 30. Juni 2027 (181 Diensttage), 40 Stunden verbraucht: 200·181 − 40·365 von
200·365; mehr verbraucht als anteilig gibt null; unbegründeter Austritt ist offen, Übernahme keine. -/
example :
    ersatzJahr ⟨2027, 6, 30⟩ (.kuendigungDienstgeber false) false 200 40 181 365 = some (.anteil 21600 73000) ∧
    ersatzJahr ⟨2027, 6, 30⟩ .kuendigungDienstnehmer false 200 150 181 365 = some (.anteil 0 73000) ∧
    ersatzJahr ⟨2027, 6, 30⟩ (.austritt false) false 200 0 181 365 = some .unionsrechtOffen ∧
    ersatzJahr ⟨2027, 6, 30⟩ .verlust false 200 0 181 365 = some .unionsrechtOffen ∧
    ersatzJahr ⟨2027, 6, 30⟩ (.austritt true) true 200 0 181 365 = some .keine ∧
    ersatzJahr ⟨2020, 1, 1⟩ .zeitablauf false 200 0 1 366 = none := by
  decide

/-- Beispiel (§ 27 Abs 4): Rückzahlung nur bei unberechtigtem Austritt oder verschuldeter Entlassung. -/
example :
    rueckzahlung ⟨2027, 1, 1⟩ (.austritt false) = some true ∧ rueckzahlung ⟨2027, 1, 1⟩ (.entlassung true) = some true ∧
    rueckzahlung ⟨2027, 1, 1⟩ (.entlassung false) = some false ∧ rueckzahlung ⟨2027, 1, 1⟩ .kuendigungDienstnehmer = some false := by
  decide

/-- Grenzen (§ 36 Abs 2): Kündigung am Montag, 4. Jänner 2027, nach drei Monaten Dienst (eine Woche): Ende Sonntag,
17. Jänner; am Sonntag, 10. Jänner, ebenfalls 17. Jänner. Nach einem Jahr (ein Monat): Zugang 31. Jänner 2027 endet am
28. Februar, Zugang 1. Februar am 31. März. -/
theorem stmk_endtermin_nach_frist_beispiele :
    endtermin ⟨2027, 1, 4⟩ 3 = ⟨2027, 1, 17⟩ ∧ endtermin ⟨2027, 1, 10⟩ 3 = ⟨2027, 1, 17⟩ ∧
    endtermin ⟨2027, 1, 11⟩ 3 = ⟨2027, 1, 24⟩ ∧ endtermin ⟨2027, 1, 31⟩ 12 = ⟨2027, 2, 28⟩ ∧
    endtermin ⟨2027, 2, 1⟩ 12 = ⟨2027, 3, 31⟩ := by
  decide +kernel

/-- Nach dem Wortlaut gäbe es beim Austritt ohne wichtigen Grund nichts; nach der Lesart RS0133974 gebühren bei 40
Wochenstunden, 181 Diensttagen von 365 und 40 verbrauchten Stunden (4·40·181 − 40·365)/365 Stunden. -/
theorem stmk_austritt_mindest : ersatzAustrittMindest 40 40 181 365 = (14360, 365) := by decide

end AustrianLawLean.StmkGVBG.Ende
