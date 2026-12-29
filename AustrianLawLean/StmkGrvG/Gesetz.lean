import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Grundversorgungsgesetz (StGVG): Voraussetzungen, Einstellung, Verjährung, Rechtsberatung

Fassung: RIS, Gesetzesnummer 20001331, Dokumentnummer des Gesetzes LST40035933, geltende Fassung am 28. Dezember 2026
(LGBl. Nr. 111/2016, zuletzt geändert durch LGBl. Nr. 43/2026, in Kraft seit 12. Juni 2026 laut § 25a Abs 4). CC BY 4.0.

Zitate (wörtlich, Auszüge):
* **§ 2 Z 2 (LST40035935):** Fremde sind „Personen, die nicht Staatsangehörige eines Mitgliedstaates der Europäischen Union oder einer
  Vertragspartei des Europäischen Wirtschaftsraumes oder Schweizer Bürger sind, und Staatenlose“.
* **§ 2 Z 3 (LST40035935), Auszug:** Hilfsbedürftigkeit „liegt nicht vor, wenn ein anderer Mitgliedstaat nach unionsrechtlichen
  Bestimmungen, der Bund, ein anderes Bundesland oder sonstige Personen, Einrichtungen oder Stellen zur Erbringung von Leistungen der
  Grundversorgung oder gleichartiger Leistungen verpflichtet sind“.
* **§ 2 Z 4 lit a und f (LST40035935), Auszug:** schutzbedürftig ist ein Fremder „ab Einbringung eines Antrages auf internationalen
  Schutz […] bis zum rechtskräftigen Abschluss […] oder bis zur Kenntnis der Behörde, dass nach der Asyl- und
  Migrationsmanagementverordnung ein anderer Staat als Österreich zuständig ist“; und „denen nach Art. 13 iVm Art. 24 der
  Statusverordnung die Flüchtlingseigenschaft zuerkannt wurde, während der ersten vier Monate nach Zuerkennung“.
* **§ 3 Abs 1 (LST40035936):** „Grundversorgung wird Leistungsberechtigten gewährt, die […] ihren Aufenthalt und Hauptwohnsitz in
  der Steiermark haben oder diesen im Fall der Zuweisung unmittelbar in der Steiermark begründen.“
* **§ 3 Abs 2 (LST40035936), Auszug:** „Keinen Anspruch auf Grundversorgung haben Fremde, die 1. in einer Betreuungseinrichtung des
  Bundes oder eines anderen Bundeslandes untergebracht sind; 2. […] zugewiesen wurden; 3. Leistungen der Grundversorgung beantragen,
  ohne dass die […] Zuweisung vorgenommen oder abgewartet wurde; 4. kein Aufenthaltsrecht haben und aus rechtlichen oder tatsächlichen
  Gründen nicht abschiebbar sind, wenn a) von der Fremdenpolizeibehörde über die Nichtabschiebbarkeit keine entsprechende Feststellung
  oder Mitteilung getroffen wurde oder b) die Nichtabschiebbarkeit schuldhaft herbeigeführt wurde […]; 5. einen Asylausschlussgrund
  gemäß § 6 AsylG 2005 verwirklicht haben oder kein Recht auf Verbleib im Bundesgebiet gemäß § 13 Abs. 2 AsylG 2005 haben.“
* **§ 6 Abs 8 (LST40035939), Auszug:** „Form und Höhe der Leistungen sind bei Leistungsberechtigten davon abhängig zu machen, dass
  sie unter Berücksichtigung der ausländerbeschäftigungsrechtlichen Bestimmungen ihre Arbeitskraft in zumutbarer Weise einsetzen
  und sich um entsprechende Erwerbsmöglichkeiten oder gemeinnützige Hilfstätigkeiten bemühen.“
* **§ 7 Abs 1 (LST40035940), Eingang:** „Zuwendungen zur Deckung des täglichen Bedarfs (§ 2 Z 9) sind einzustellen oder
  einzuschränken, wenn Leistungsberechtigte“; Z 1: „ohne begründete Abmeldung länger als 24 Stunden verlassen“; Z 2: „keinen
  Nachweis darüber erbracht haben, dass der Antrag auf internationalen Schutz innerhalb von zwei Wochen nach der Ankunft in Österreich
  gestellt wurde“; Z 12: „gemäß § 38a SPG weggewiesen werden“; Z 13: „Hilfstätigkeiten gemäß § 10 Abs. 3 verweigern“.
* **§ 7 Abs 2 (LST40035940):** „alle weiteren gewährten materiellen Leistungen in den Fällen des Abs. 1 Z 5 und 12 sowie nach
  zweimaliger Verweigerung in den Fällen des Abs. 1 Z 13 und 14 einzustellen und in allen anderen Fällen des Abs. 1 einzuschränken.“
* **§ 7 Abs 3 (LST40035940):** „Eine Einstellung und Einschränkung gemäß Abs. 1 und 2 hat verhältnismäßig zu erfolgen. Der
  Entscheidung hat eine Anhörung der betroffenen Person, soweit diese ohne Aufschub möglich ist, voranzugehen.“
* **§ 7 Abs 4 (LST40035940):** „Leistungen gemäß § 4 Z 9 sind zu gewährleisten“ (Abs 4, neben dem angemessenen Lebensstandard).
* **§ 8 (LST40035941):** „Die Unterstützung für Leistungsberechtigte, die für mindestens 24 Stunden angehalten werden, ruht für die
  Dauer der Anhaltung.“
* **§ 11 Abs 2 (LST40035944):** „Die Rückersatzansprüche verjähren, wenn seit Ablauf des Kalenderjahres, in dem die Leistung erbracht
  worden ist, mehr als fünf Jahre verstrichen sind.“
* **§ 13 Abs 2 und 3 (LST40035946), Auszug:** Information „innerhalb von 15 Tagen ab Leistungsgewährung“; die Landesregierung
  entscheidet mit Bescheid unter anderem bei Verweigerung oder Einstellung der Leistungen nach § 4 Z 1, 2, 3 oder 11 für Gruppen nach § 2 Z 4 lit a
  und d.
* **§ 14 Abs 1 (LST40035947):** Unentgeltliche Rechtsberatung „wenn der Leistungsberechtigte nicht über ausreichende finanzielle Mittel
  verfügt, um selbst für eine Rechtsberatung und Rechtsvertretung zu sorgen.“
* **§ 15 (LST40035948):** Anzeige „umgehend, jedoch längstens innerhalb von drei Werktagen ab Kenntnis“.
* **§ 20 Abs 3 Z 1 (LST40035952), Auszug:** Geldstrafe „bis zu € 1.700,--“ für Verwaltungsübertretungen nach Abs 1 Z 1.
* **§ 24 Abs 1 bis 3 (LST40035954), Auszug:** § 6 Abs 8 in der Fassung LGBl. Nr. 43/2026 gilt „ausschließlich für die Gewährung von
  Leistungen, die nach Inkrafttreten der Novelle […] beantragt werden“; für Beschwerdeverfahren über vor dem Inkrafttreten erlassene
  Entscheidungen „ist § 7 Abs. 1 in der Fassung LGBl. Nr. 68/2025 weiterhin anwendbar“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 in der Normsuche der RIS-Judikatur mit ‚GrundversorgungsG Stmk 2016‘: VwGH 7 Rechtssätze (aus
Ra 2021/17/0047 und Ra 2022/17/0071, gelesen), VfGH keine, LVwG 13 Treffer (nur auszugsweise angesehen). LVwG Steiermark
70.36-7278/2022 betrifft Behindertenhilfe für eine Person in Grundversorgung und zitiert dieses Gesetz nur.

* **VwGH Ra 2021/17/0047, 13. November 2024:** Asylberechtigte gehören während der ersten vier Monate nach Asylgewährung zum
  Personenkreis; das bestätigt die Grenze von `schutzFeststehend`. Zum Einkommen siehe „Spannungen“.

## Spannungen

### Familienbeihilfe zählt in den ersten vier Monaten nicht zum Einkommen
**Art:** Unionsrecht

**Wortlaut:** § 6 Abs 7 StGVG (LST40035939) stellt auf das Einkommen und Vermögen der Leistungsberechtigten ab, § 11 Abs 1 Z 1
(LST40035944) verlangt Rückerstattung bei nicht berücksichtigtem Einkommen.

**Rechtsprechung:** VwGH Ra 2021/17/0047, 13. November 2024 (ebenso Ra 2022/17/0071): Nach unionsrechtskonformer Auslegung führt
der Bezug von Familienbeihilfe durch Asylberechtigte in den ersten vier Monaten zu keiner Kürzung oder Rückforderung. Die
Entscheidung erging zur Fassung vor LGBl. Nr. 43/2026.

**Modell:** Einkommensbegriff und Rückerstattung sind nicht modelliert; kein Ergebnis hängt davon ab.

## Geltungsbeginn

Die modellierten Bestimmungen gelten in der Fassung LGBl. Nr. 43/2026 seit 12. Juni 2026; vorher `offen`. § 11 Abs 2 hatte davor
eine Verjährungsfrist von drei statt fünf Jahren (LST40020357); eine Übergangsregel dazu fehlt. Nach § 24 Abs 2 und 3 gelten alte
rechtskräftige Bescheide fort und in anhängigen Beschwerden gilt § 7 Abs 1 alter Fassung. Die übrigen früheren Fassungen sind nicht
verglichen.

## Befunde

* **Asylausschlussgrund (`ausschluss_geht_vor`):** Er oder ein fehlendes Recht auf Verbleib schließen aus (§ 3 Abs 2 Z 5).
* **Kenntnis eines anderen Staats (`kenntnis_endet_schutz`):** Dann endet die Schutzbedürftigkeit des Antragstellers.
* **Vier Monate (`fluechtling_vier_monate`):** Vollendete Monate (Lesart).
* **24 Stunden (`abwesenheit_24_stunden`, `ruhen_ab_24_stunden`):** „länger als 24 Stunden“ beim Verlassen, „mindestens 24 Stunden“
  bei der Anhaltung: Bei genau 24 Stunden ruht die Unterstützung, ein Einstellungsgrund fehlt.
* **Einstellung oder Einschränkung (`zweimal_einstellung`):** § 7 Abs 1 verlangt bei jedem Grund eine der beiden Maßnahmen bei den
  Zuwendungen; alle weiteren Leistungen sind nach Abs 2 nur bei Z 5, Z 12 und zweimaliger Verweigerung einzustellen.
* **Verjährung (`verjaehrung_fuenf_jahre`):** Mehr als fünf Jahre seit Ablauf des Leistungsjahres; Wochenende am 31. Dezember: `offen`
  bis zum nächsten Werktag. Für Leistungen vor dem 12. Juni 2026 (damals drei Jahre) steht das Ergebnis nur fest, solange drei
  Jahre nicht oder sobald fünf Jahre verstrichen sind.
* **Anzeige (`anzeige_drei_werktage`):** „umgehend, jedoch längstens“ in drei Werktagen; am dritten Tag ist sie nicht schon deshalb
  rechtzeitig.

**Annahmen:** Tatsachen sind Eingaben, Wertungen ohne Voreinstellung; Werktage werden als Eingabe gezählt.

## Nicht modelliert

* Die Gründe des § 7 Abs 1 im Einzelnen (Z 2 bis 4, 6 bis 11, 14, 15), § 7 Abs 4 und 5.
* Die Leistungen und Höhe (§§ 4 bis 6), private Einrichtungen und Hausordnung (§§ 9, 10).
* Rückerstattungsfälle, Teilzahlungen und Härte (§ 11 Abs 1, 3 bis 5), Entscheidung und Information (§ 13).
* §§ 16 bis 23, 24a bis 26.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Z 2 und Z 4, § 3 Abs 1 und 2, § 7 Abs 1 bis 3, § 8, § 11 Abs 2, § 14 Abs 1, § 15 StGVG | `ausschluss_geht_vor`, `abwesenheit_24_stunden`, `zweimal_einstellung`, `verjaehrung_fuenf_jahre`, `anzeige_drei_werktage`

namespace AustrianLawLean.StmkGrvG.Gesetz

open Grundlagen.Wertung Grundlagen.Wertung.Wertung
open Grundlagen Grundlagen.Fristende

/-- Schutzgruppe nach § 2 Z 4 lit a bis f (Tatsachen). -/
inductive Schutz where
  /-- lit a: Antragsteller, `anderesLandZustaendig`: Kenntnis, dass ein anderer Staat zuständig ist (Ende des Schutzes). -/
  | antragsteller (anderesLandZustaendig : Bool)
  /-- lit b: Aufenthaltsrecht nach § 57 Abs 1 Z 1 oder 2 AsylG 2005 oder Verordnung nach § 62. -/
  | aufenthaltsrecht
  /-- lit c: kein Aufenthaltsrecht, nicht abschiebbar. -/
  | nichtAbschiebbar
  /-- lit d: wiederauflebende vorläufige Aufenthaltsberechtigung. -/
  | wiederaufgelebt
  /-- lit e: subsidiärer Schutz. -/
  | subsidiaer
  /-- lit f: Flüchtlingseigenschaft, `monate` vollendete Monate nach Zuerkennung (Lesart). -/
  | fluechtling (monate : Nat)
  /-- Keine der Gruppen. -/
  | keiner
  deriving DecidableEq, Repr

/-- Steht der Schutz aus den Tatsachen fest? Antragsteller nur ohne Kenntnis eines anderen zuständigen Staates; Flüchtlinge nur in
    den ersten vier vollendeten Monaten. -/
def schutzFeststehend : Schutz → Bool
  | .keiner => false
  | .antragsteller anderes => !anderes
  | .fluechtling monate => decide (monate < 4)
  | _ => true

/-- Die Tatsachen und Wertungen eines Falls. Jedes Feld ist Pflicht; es gibt keine stille Voreinstellung. -/
structure Fall where
  /-- § 2 Z 2: kein Staatsangehöriger eines EU-, EWR-Staates oder der Schweiz, oder staatenlos. -/
  fremd : Bool
  /-- § 3 Abs 1: Aufenthalt und Hauptwohnsitz in der Steiermark oder unmittelbare Begründung im Fall der Zuweisung. -/
  wohnsitzOderBegruendung : Bool
  /-- § 3 Abs 2 Z 1: in einer Betreuungseinrichtung des Bundes oder eines anderen Landes untergebracht. -/
  betreuungAnders : Bool
  /-- § 3 Abs 2 Z 2: nach der Grundversorgungsvereinbarung einem anderen Bundesland zugewiesen. -/
  zugewiesenAnders : Bool
  /-- § 3 Abs 2 Z 3: Leistung beantragt, ohne dass die Zuweisung vorgenommen oder abgewartet wurde. -/
  ohneZuweisung : Bool
  /-- § 3 Abs 2 Z 4 lit a: keine Feststellung der Fremdenpolizei über die Nichtabschiebbarkeit. -/
  keineFeststellung : Bool
  /-- § 3 Abs 2 Z 4 lit b: Nichtabschiebbarkeit schuldhaft herbeigeführt (Wertung). -/
  schuldhaftNichtabschiebbar : Wertung
  /-- § 3 Abs 2 Z 5: Asylausschlussgrund nach § 6 AsylG 2005 oder kein Recht auf Verbleib nach § 13 Abs 2 AsylG 2005. -/
  asylAusschluss : Bool
  /-- § 2 Z 3: Hilfsbedürftigkeit (Wertung). -/
  hilfsbeduerftig : Wertung
  /-- § 2 Z 3: ein anderer Mitgliedstaat, der Bund, ein anderes Land oder eine andere Stelle ist zur Leistung verpflichtet. -/
  verpflichtetAnderer : Bool
  /-- § 2 Z 4: Schutzgruppe. -/
  schutz : Schutz

/-- § 3 Abs 2 Z 1 bis 3 und Z 5: Ausschlüsse aus den Tatsachen. -/
def ausschlussFeststeht (f : Fall) : Bool :=
  f.betreuungAnders || f.zugewiesenAnders || f.ohneZuweisung || f.asylAusschluss

/-- § 3 Abs 2 Z 4: Der Ausschluss der Nichtabschiebbaren greift bei lit a oder lit b (Alternativen) und nur für die Gruppe lit c. -/
def nichtAbschiebbarAusschluss (f : Fall) : Wertung :=
  if f.schutz = .nichtAbschiebbar then oder (ofBool f.keineFeststellung) f.schuldhaftNichtabschiebbar else nein

/-- §§ 2, 3, 7, 8, 11, 14 und 15 gelten in der Fassung LGBl. Nr. 43/2026 seit 12. Juni 2026. -/
def stand43 : Datum := ⟨2026, 6, 12⟩

/-- Ein Tag im geltenden Stand, für die Beispiele. -/
def heute : Datum := ⟨2026, 12, 28⟩

/-- § 2 bis § 3: Anspruch (das Ruhen während einer Anhaltung, § 8, geht nicht ein; siehe `ruhenAusloeser`). Feststehende Ausschlüsse, eine Verpflichtung eines anderen, fehlende Fremdeneigenschaft, fehlender
    Wohnsitz oder fehlender Schutz ergeben `nein`; sonst entscheidet die Hilfsbedürftigkeit. -/
def anspruch (stichtag : Datum) (f : Fall) : Wertung :=
  if Datum.lt stichtag stand43 then offen
  else if !f.fremd || !f.wohnsitzOderBegruendung || ausschlussFeststeht f || f.verpflichtetAnderer || !schutzFeststehend f.schutz then nein
  else und (nicht (nichtAbschiebbarAusschluss f)) f.hilfsbeduerftig

/-- **Satz (Ausschluss geht vor):** Wer einen Asylausschlussgrund verwirklicht hat, hat seit `stand43` keinen Anspruch (§ 3
    Abs 2 Z 5). -/
theorem ausschluss_geht_vor (stichtag : Datum) (ht : Datum.lt stichtag stand43 = false) (f : Fall) (h : f.asylAusschluss = true) :
    anspruch stichtag f = nein := by
  simp [anspruch, ausschlussFeststeht, ht, h]

/-- **Satz (Antragsteller endet mit Kenntnis):** Sobald die Behörde weiß, dass ein anderer Staat zuständig ist, ist der Schutz des
    Antragstellers nicht mehr gegeben (§ 2 Z 4 lit a). -/
theorem kenntnis_endet_schutz (n : Bool) (h : n = true) : schutzFeststehend (.antragsteller n) = false := by
  simp [schutzFeststehend, h]

/-- **Satz (Flüchtlinge in vier Monaten):** Nach drei vollendeten Monaten gilt die Schutzgruppe lit f, nach vier nicht mehr. -/
theorem fluechtling_vier_monate : schutzFeststehend (.fluechtling 3) = true ∧ schutzFeststehend (.fluechtling 4) = false := by
  decide

/-- Beispiel: Ein Antragsteller mit Wohnsitz in der Steiermark, ohne Ausschluss, hilfsbedürftig: Anspruch steht zu. -/
def beispielAntragsteller : Fall :=
  { fremd := true, wohnsitzOderBegruendung := true, betreuungAnders := false, zugewiesenAnders := false,
    ohneZuweisung := false, keineFeststellung := false, schuldhaftNichtabschiebbar := nein, asylAusschluss := false,
    hilfsbeduerftig := ja, verpflichtetAnderer := false, schutz := .antragsteller false }

example : anspruch heute beispielAntragsteller = ja := by decide
example : anspruch ⟨2026, 6, 11⟩ beispielAntragsteller = offen ∧ anspruch ⟨2026, 6, 12⟩ beispielAntragsteller = ja := by decide
example : anspruch heute { beispielAntragsteller with schutz := .antragsteller true } = nein := by decide
example : anspruch heute { beispielAntragsteller with asylAusschluss := true } = nein := by decide
example : anspruch heute { beispielAntragsteller with schutz := .nichtAbschiebbar, keineFeststellung := true } = nein := by decide
example : anspruch heute { beispielAntragsteller with schutz := .nichtAbschiebbar, schuldhaftNichtabschiebbar := offen }
    = offen := by decide

/-- § 7 Abs 1 Z 1: „länger als 24 Stunden“ ohne begründete Abmeldung verlassen; die Dauer in Minuten. -/
def abwesenheitAusloeser (stichtag : Datum) (minuten : Nat) (begruendetAbgemeldet : Bool) : Wertung :=
  if Datum.lt stichtag stand43 then offen else ofBool (decide (minuten > 24 * 60) && !begruendetAbgemeldet)

/-- **Satz (24 Stunden):** Bei genau 24 Stunden Abwesenheit fehlt der Auslöser, eine Minute länger liegt er vor, außer bei
    begründeter Abmeldung. -/
theorem abwesenheit_24_stunden : abwesenheitAusloeser heute 1440 false = nein ∧ abwesenheitAusloeser heute 1441 false = ja ∧
    abwesenheitAusloeser heute 1500 true = nein ∧ abwesenheitAusloeser ⟨2026, 6, 11⟩ 1500 false = offen := by
  decide

/-- § 7 Abs 2: Sind alle weiteren materiellen Leistungen einzustellen? Ja in den Fällen des Abs 1 Z 5 (`ordnung`) und Z 12
    (`wegweisung`) sowie nach zweimaliger Verweigerung in den Fällen Z 13 und 14; in den übrigen Fällen ist einzuschränken
    (`nein`). Vor `stand43` offen. Lesart: Die Verweigerungen nach Z 13 und 14 werden zusammen gezählt; der Text lässt auch eine
    Zählung je Ziffer zu. `nein` heißt „einschränken“ nur, wenn überhaupt ein Grund nach Abs 1 vorliegt. -/
def einstellungPflicht (stichtag : Datum) (ordnung wegweisung : Bool) (verweigerungen : Nat) : Wertung :=
  if Datum.lt stichtag stand43 then offen else ofBool (ordnung || wegweisung || decide (verweigerungen ≥ 2))

/-- **Satz (Zweimal Einstellung):** Die erste Verweigerung führt nicht zur Einstellung aller weiteren Leistungen, die zweite
    schon; die Wegweisung führt immer dazu. -/
theorem zweimal_einstellung : einstellungPflicht heute false false 1 = nein ∧ einstellungPflicht heute false false 2 = ja ∧
    (∀ n, einstellungPflicht heute false true n = ja) ∧ einstellungPflicht ⟨2026, 6, 11⟩ false true 0 = offen := by
  have h : Datum.lt heute stand43 = false := by decide
  refine ⟨by decide, by decide, fun n => ?_, by decide⟩
  simp [einstellungPflicht, h, ofBool]

/-- § 7 Abs 3: Darf eine Einstellung oder Einschränkung jetzt verfügt werden? Verlangt sind ein Auslöser, Verhältnismäßigkeit und
    die vorangehende Anhörung (soweit ohne Aufschub möglich). `nein` bei fehlender Anhörung heißt nur: noch nicht; die Pflicht
    des Abs 1 bleibt. `altesBeschwerdeverfahren`: Beschwerde gegen eine vor dem 12. Juni 2026 erlassene Entscheidung, dort
    gilt § 7 Abs 1 alter Fassung (§ 24 Abs 3, `offen`). -/
def massnahmeZulaessig (stichtag : Datum) (altesBeschwerdeverfahren angehoertOderUnmoeglich : Bool)
    (verhaeltnismaessig ausloeser : Wertung) : Wertung :=
  if Datum.lt stichtag stand43 || altesBeschwerdeverfahren then offen
  else und ausloeser (und (ofBool angehoertOderUnmoeglich) verhaeltnismaessig)

example : massnahmeZulaessig heute false false ja ja = nein := by decide
example : massnahmeZulaessig heute false true ja offen = offen := by decide
example : massnahmeZulaessig heute false true ja ja = ja := by decide

/-- § 8: Die Unterstützung ruht bei Anhaltung für mindestens 24 Stunden. -/
def ruhenAusloeser (stichtag : Datum) (stunden : Nat) : Wertung :=
  if Datum.lt stichtag stand43 then offen else ofBool (decide (stunden ≥ 24))

/-- **Satz (Ruhen ab 24 Stunden):** Bei 23 Stunden Anhaltung ruht die Unterstützung nicht, bei 24 Stunden schon. -/
theorem ruhen_ab_24_stunden : ruhenAusloeser heute 23 = nein ∧ ruhenAusloeser heute 24 = ja := by
  decide

/-- § 11 Abs 2: Rückersatzansprüche verjähren, wenn seit Ablauf des Kalenderjahres der Leistung mehr als fünf Jahre verstrichen
    sind. Bis zum 31. Dezember des dritten Folgejahres `nein` (nach keiner der beiden Fassungen verjährt), auch bei Unterbrechung;
    bei Unterbrechung (§ 1497 ABGB) sonst `offen`. Für Leistungen vor dem 12. Juni 2026 stand in Abs 2 eine Frist von drei Jahren
    (LST40020357) ohne Übergangsregel: Waren die drei Jahre schon vor dem 12. Juni 2026 verstrichen (Leistungsjahre bis 2022), bleibt
    die Verjährung (`ja`; die Verlängerung wirkt nach § 5 ABGB nicht zurück). Sonst `ja` erst, wenn auch die fünf Jahre verstrichen
    sind, bis dahin `offen`. Für spätere Leistungen
    `nein` bis zum 31. Dezember des fünften Folgejahres, `ja` nach dem nächsten Werktag, dazwischen `offen`. Leistungen vor dem
    10. September 2016 (früheres Gesetz) `offen`. -/
def verjaehrt (leistung heute : Datum) (unterbrochen : Bool) : Wertung :=
  if Datum.lt leistung ⟨2016, 9, 10⟩ then offen
  else if rechtzeitigMitOderOhneVerschiebung ⟨leistung.jahr + 3, 12, 31⟩ heute = ja then nein
  else if unterbrochen then offen
  else if leistung.jahr + 3 < 2026 && !Datum.lt heute stand43 then ja
  else
    let fuenf := rechtzeitigMitOderOhneVerschiebung ⟨leistung.jahr + 5, 12, 31⟩ heute
    if Datum.lt leistung stand43 then (if fuenf = nein then ja else offen) else nicht fuenf

/-- **Satz (Verjährung nach fünf Jahren):** Leistung am 1. Juli 2026: am 31. Dezember 2031 nicht verjährt, am 1. Februar 2032
    verjährt. Eine Leistung von 2025 ist nach fünf Jahren jedenfalls verjährt, zwischen drei und fünf Jahren offen, eine von 2020
    im Dezember 2026 verjährt. -/
theorem verjaehrung_fuenf_jahre : verjaehrt ⟨2026, 7, 1⟩ ⟨2031, 12, 31⟩ false = nein ∧
    verjaehrt ⟨2026, 7, 1⟩ ⟨2032, 2, 1⟩ false = ja ∧ verjaehrt ⟨2025, 7, 1⟩ ⟨2032, 2, 1⟩ false = ja ∧
    verjaehrt ⟨2025, 7, 1⟩ ⟨2029, 6, 1⟩ false = offen ∧ verjaehrt ⟨2025, 7, 1⟩ ⟨2026, 12, 28⟩ false = nein ∧
    verjaehrt ⟨2020, 5, 1⟩ ⟨2026, 12, 28⟩ false = ja ∧ verjaehrt ⟨2022, 5, 1⟩ ⟨2026, 12, 28⟩ false = ja ∧
    verjaehrt ⟨2023, 5, 1⟩ ⟨2027, 1, 4⟩ false = offen ∧ verjaehrt ⟨2026, 7, 1⟩ ⟨2027, 1, 1⟩ true = nein := by
  decide

/-- Die Stichtage: Leistungen ab dem 10. September 2016 werden gerechnet; bei Unterbrechung nach drei Jahren `offen`; die alte
    dreijährige Frist wirkt erst ab dem 12. Juni 2026. -/
theorem verjaehrung_stichtage : verjaehrt ⟨2016, 9, 9⟩ ⟨2026, 12, 28⟩ false = offen ∧
    verjaehrt ⟨2016, 9, 10⟩ ⟨2026, 12, 28⟩ false = ja ∧ verjaehrt ⟨2020, 5, 1⟩ ⟨2026, 12, 28⟩ true = offen ∧
    verjaehrt ⟨2022, 5, 1⟩ ⟨2026, 6, 12⟩ false = ja ∧ verjaehrt ⟨2022, 5, 1⟩ ⟨2026, 6, 11⟩ false = offen ∧
    verjaehrt ⟨2026, 6, 12⟩ ⟨2030, 6, 1⟩ false = nein ∧ verjaehrt ⟨2026, 6, 12⟩ ⟨2032, 2, 1⟩ false = ja ∧
    verjaehrt ⟨2021, 5, 1⟩ ⟨2024, 12, 31⟩ false = nein ∧ verjaehrt ⟨2021, 5, 1⟩ ⟨2025, 1, 2⟩ false = offen ∧
    verjaehrt ⟨2026, 7, 1⟩ ⟨2032, 1, 2⟩ false = ja := by
  decide

/-- § 15: Änderungen sind „umgehend“, längstens binnen drei Werktagen ab Kenntnis anzuzeigen. `werktage` zählt die Werktage
    (Eingabe), `umgehend` ist eine Wertung. Nach dem dritten Werktag `nein`, sonst entscheidet `umgehend`. -/
def anzeigeRechtzeitig (stichtag : Datum) (werktage : Nat) (umgehend : Wertung) : Wertung :=
  if Datum.lt stichtag stand43 then offen else und (ofBool (decide (werktage ≤ 3))) umgehend

/-- **Satz (Drei Werktage):** Nach dem dritten Werktag ist die Anzeige nie rechtzeitig, am dritten kann sie es sein. -/
theorem anzeige_drei_werktage : anzeigeRechtzeitig heute 3 ja = ja ∧ (∀ w u, 3 < w → anzeigeRechtzeitig heute w u = nein) ∧
    anzeigeRechtzeitig heute 3 offen = offen := by
  refine ⟨by decide, fun w u hw => ?_, by decide⟩
  have h1 : Datum.lt heute stand43 = false := by decide
  have h2 : decide (w ≤ 3) = false := by simp; omega
  unfold anzeigeRechtzeitig
  rw [h1, h2]
  cases u <;> rfl

/-- § 14 Abs 1: Unentgeltliche Rechtsberatung und -vertretung nur bei einer Beschwerde gegen einen Bescheid nach § 13 Abs 3 Z 1
    und wenn keine ausreichenden Mittel vorhanden sind. -/
def rechtsberatungAnspruch (stichtag : Datum) (beschwerdeGegenBescheid ausreichendeMittel : Bool) : Wertung :=
  if Datum.lt stichtag stand43 then offen else ofBool (beschwerdeGegenBescheid && !ausreichendeMittel)

example : rechtsberatungAnspruch heute true true = nein ∧ rechtsberatungAnspruch heute true false = ja ∧
    rechtsberatungAnspruch heute false false = nein ∧ rechtsberatungAnspruch ⟨2026, 6, 11⟩ true false = offen := by decide

end AustrianLawLean.StmkGrvG.Gesetz
