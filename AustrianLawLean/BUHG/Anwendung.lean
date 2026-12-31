import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Bundes-Umwelthaftungsgesetz: Anwendungsbereich, Kostenbefreiung, Strafrahmen, Übergang

Fassung: RIS, Bundes-Umwelthaftungsgesetz (Gesetzesnummer `20006304`), Gesamttext in Kraft am 29. Dezember 2026
(Abruf 29. 12. 2026, Gesamttext).
Fassung: § 2 (`NOR40134812`), seit 29. Dezember 2011
Fassung: § 3 (`NOR40105864`), seit 20. Juni 2009
Fassung: § 8 (`NOR40151695`), seit 1. Jänner 2014 (Abs 3 gleich wie seit 20. Juni 2009, siehe unten)
Fassung: § 12 (`NOR40105873`), seit 20. Juni 2009
Fassung: § 14 (`NOR40105875`), seit 20. Juni 2009
Fassung: § 18 (`NOR40209169`), seit 23. November 2018 (Z 1 bis 3 gleich wie in der Vorfassung bis 22. November 2018)

## Geltungsbeginn

Das Gesetz gilt seit 20. Juni 2009: Die Vorfassung bis 22. November 2018 nennt BGBl. I Nr. 55/2009 mit
Inkrafttreten 20. Juni 2009. Für Schäden durch Emissionen vor diesem Tag sagt § 18 Z 1, dass das Gesetz nicht anzuwenden ist.
Die Strafbestimmung § 14 steht im RIS ohne frühere Fassung. Der Wortlaut von § 8 Abs 3 (Z 1, Z 2 und Schlussteil) ist in den
Fassungen 2009 bis 2011, 2011 bis 2013 und seit 2014 (`NOR40151695`) gleich, geprüft durch
Vergleich der Texte; außerhalb von Abs 3 haben sich Abs 1 Satz 1 (seit 2014 ‚Verfahren vor den Verwaltungsgerichten‘ statt
‚administrativen Rechtsmittelverfahren‘) und Abs 5 (Rechtsnachfolger) geändert. § 18 Z 1 bis 3 sind gleich wie in der Vorfassung
bis 22. November 2018 (Vergleich der Texte). Die Vorfassung des § 18 hat keinen Schlussteil zu den Wasserkörpern.

## Was der Text sagt

§ 2 Abs 2: Ist die Verschmutzung nicht klar abgegrenzt, ist das Gesetz „nur dann anzuwenden, wenn ein ursächlicher
Zusammenhang zwischen dem Schaden und den Tätigkeiten einzelner Betreiber festgestellt werden kann“. Das ist eine
notwendige Bedingung: Fehlt sie, ist das Gesetz nicht anzuwenden; ist sie erfüllt, folgt daraus noch nichts.

§ 3 Abs 1 und 2 und 3: Ausgenommen sind Schäden durch „bewaffnete Konflikte, Feindseligkeiten, Bürgerkrieg, Aufstände oder
terroristische Angriffe“ oder durch „ein außergewöhnliches, unabwendbares und nicht beeinflussbares Naturereignis“, soweit das
Atomhaftungsgesetz 1999 gilt, und Tätigkeiten, deren Hauptzweck die Landesverteidigung oder die internationale Sicherheit ist,
oder deren alleiniger Zweck der Schutz vor Naturkatastrophen ist.

§ 8 Abs 3: Der Betreiber hat die Kosten nicht zu tragen, wenn er nachweist, dass der Schaden oder die unmittelbare Gefahr
Z 1 „durch einen Dritten … verursacht wurden und eingetreten sind, obwohl geeignete Sicherheitsvorkehrungen getroffen wurden“
und er weiters nachweist, dass ohne die Voraussetzungen des § 2 Abs 1 Z 1 auch keine dem § 31 WRG 1959 unterliegende
Gewässerverunreinigung vorliegt, oder Z 2 „auf die Befolgung von Aufträgen oder Anordnungen einer Behörde zurückzuführen sind, sofern es
sich nicht um Aufträge oder Anordnungen infolge von Emissionen oder Vorfällen handelt, die durch die eigenen Tätigkeiten des Betreibers
verursacht wurden“. Der Schlussteil fügt an, dass der Betreiber „unter denselben Voraussetzungen“ Anspruch auf Ersatz seiner Kosten hat.

§ 14 Abs 1 bis 3: Verwaltungsübertretungen mit Geldstrafe „bis zu 3 500 €“ (Abs 1 Z 1 und 2), „bis zu 15 000 €“ (Abs 2),
„bis zu 35 000 €“ (Abs 3 Z 1 bis 4). Abs 4: „Eine Übertretung nach Abs. 1 bis 3 ist nicht zu bestrafen, wenn sie den Tatbestand
einer gerichtlich strafbaren Handlung erfüllt.“ Die Beträge sind Höchstbeträge, keine festen Strafen.

§ 18 Z 1 bis 3: Das Gesetz ist nicht anzuwenden auf Schäden durch Emissionen, Ereignisse oder Vorfälle „vor dem Inkrafttreten“
(Z 1); auf Schäden durch Vorfälle nach dem Inkrafttreten, „sofern sie auf eine Tätigkeit zurückzuführen sind, die unzweifelhaft vor dem
Inkrafttreten dieses Bundesgesetzes beendet war“ (Z 2); und auf Schäden, „wenn seit den schadensverursachenden Emissionen, Ereignissen
oder Vorfällen mehr als 30 Jahre vergangen sind“ (Z 3).

## Annahmen (Lesarten)

* **Inkrafttreten:** 20. Juni 2009 (Fassungsdatum des RIS). Eingabe ist das Datum der Emission, nicht das des Schadens.
* **„Mehr als 30 Jahre“:** Am Jahrestag selbst sind 30 Jahre noch nicht „mehr als 30 Jahre vergangen“. Gezählt wird mit
  `Datum.plusJahre` (gleicher Monat und Tag, Schaltjahr-Regel des Grundlagenmoduls). Das ist eine Zählweise, kein Wortlaut.
* **Andauernde Emissionen:** Dauert die Emission seit der Zeit vor dem Inkrafttreten an, oder liegt ihr Beginn mehr als 30 Jahre
  zurück und dauert sie an, bleibt § 18 `offen` (Eingabe `dauertAn`; KLVwG-691/6/2016 wendet das Gesetz auf andauernde Emissionen an).
* **„Unzweifelhaft beendet“** (§ 18 Z 2): Eingabe `taetigkeitVorInkraftBeendet`. `ja` = nachgewiesen; `nein` oder Zweifel = nicht nachgewiesen (Beweislast zugunsten des Fortbestehens, KLVwG-691/6/2016); `offen` = noch nicht geprüft. Keine Voreinstellung.
* **Prüfungstag** (§ 18 Z 3): Die Eingabe `heute` ist der Tag der Prüfung; der Text nennt keinen Tag (Annahme).
* **Nachweis** (§ 8 Abs 3) ist eine Eingabe mit Beweisergebnis: `ja` heißt „nachgewiesen“, `offen` heißt „noch nicht entschieden“.
* **Behördenauftrag** (§ 8 Abs 3 Z 2) ist eine Tatsache: Ein Auftrag oder eine Anordnung liegt vor, wenn die Eingabe `ja` ist.
* **Höchstbeträge** (§ 14): Die Beträge gelten in der Fassung seit 2009 unverändert (kein Fassungseintrag im RIS).
* **Tatzeit** (VStG § 31): Die Verfolgung hängt an der Tatzeit; das Modell hat keine Tatzeit als Eingabe und rechnet keine Verfolgungsfrist.

## Rechtsprechung

Titelsuche am 29. Dezember 2026. Justiz: kein Treffer zum Titel und keiner zu
‚Umwelthaftung Übergangsbestimmung‘. Ein OGH-Treffer (11 Ob 214/22k, 20. 9. 2023) nennt das Wort nur für ein Landesgesetz.
Einschlägig ist der Beschluss des Landesverwaltungsgerichts Kärnten KLVwG-691/6/2016 (27. 10. 2016) zu § 18 Z 1 und Z 2 sowie
§ 2 Abs 2: Das Wort „unzweifelhaft“ in § 18 Z 2 ist nach diesem Beschluss eine Beweislastregelung zugunsten des Fortbestehens der
Tätigkeit. Daraus folgt die Eingabe oben: Zweifel gelten als nicht nachgewiesen. Der Beschluss ist ein Landesverwaltungsgericht,
kein Höchstgericht, und ist nur in den für diese Frage nötigen Teilen gelesen. Nicht gelesen und nicht angeführt sind weitere
Entscheidungen zu B-UHG (VwGH, Lvwg 2019). Bvwg: kein Treffer (Abfrage am 29. 12. 2026).

## Befunde

* § 2 Abs 2 ist eine Voraussetzung, keine Befugnis: Ein `ja` für den Zusammenhang macht das Gesetz nicht schon anwendbar (Satz `zusammenhang_nie_ja`).
* Die Ausnahme nach § 3 Abs 1 Z 2 (Naturereignis) gilt nur für ein ‚außergewöhnliches, unabwendbares und nicht beeinflussbares‘ Ereignis:
  Die Eingabe muss alle drei Merkmale zusammen erfüllen. Dieses Modell rechnet nur mit der Eingabe, es prüft den Begriff nicht.
* Die Kostenbefreiung nach § 8 Abs 3 Z 1 braucht drei Dinge zugleich, Z 2 braucht zwei: Ein Dritter allein, ohne die Vorkehrungen, befreit nicht (Beispiel `kostenbefreit`, erstes Beispiel).
* § 14 nennt Höchstbeträge. Die Strafe im Einzelfall bestimmt die Behörde nach dem VStG (§ 19, nicht gelesen); das Modell gibt nur den Höchstbetrag an.
* § 14 Abs 4 verdrängt die Strafbarkeit nach diesem Gesetz, sobald ein gerichtlich strafbarer Tatbestand erfüllt ist (Satz `gerichtlich_nicht_nach_gesetz`, `buhg_erklaerung_grenzen`).
* § 18 Z 3 schließt Schäden aus, die seit über 30 Jahren verursacht wurden. Am Jahrestag bleibt es anwendbar (Satz `dreissig_jahre_am_jahrestag`).

## Nicht modelliert

* § 1, § 4 (Begriffe: Umweltschaden, Gefahr, Betreiber, Kosten), § 5 bis § 7 (Vermeidungs- und Sanierungspflichten, Anhänge 2 und 3): kein Ergebnis über einen Betrag oder eine Frist; `unverzüglich` ist keine Zahl.
* Anhang 1 (Tätigkeiten nach § 2 Abs 1): eine Liste, an der die Anwendung hängt; Eingabe des Aufrufers, nicht als Liste modelliert.
* § 2 Abs 1 Z 2 (Boden) mit der Einschränkung auf Anhang 1 Z 1 bis 11 und 15: nicht modelliert, § 2 Abs 1 bleibt Eingabe.
* § 3 Abs 2 (Atomhaftung): „soweit“ bedeutet eine Teilmenge; das Modell nimmt nur ein Gesamtergebnis (Eingabe) auf.
* § 8 Abs 1 und 2 (Kostenumfang, Verordnungsermächtigung, Sicherheitsleistung in Höhe des geschätzten Aufwands): kein Betrag im Gesetz.
* § 8 Abs 5 bis 7 (Kostenhaftung des Eigentümers, Rechtsnachfolge, Parteistellung des Bundes): nicht modelliert.
* § 9 bis § 11 und § 13 (Behörde, Umweltbeschwerde, Rechtsschutz): Verfahrensregeln ohne Frist, die hier gerechnet wird.
* § 18 Schlussteil (Wasserkörper nach der Richtlinie 2000/60/EG): nicht modelliert.
* Verfolgung der Verwaltungsübertretung (VStG § 31 Abs 1): seit 1. Juli 2013 unzulässig, wenn binnen einem Jahr keine Verfolgungshandlung
  vorgenommen wurde (geltende Fassung `NOR40205633`, seit 1. Jänner 2019 gültig; Fassung 1. 7. 2013 bis 31. 12. 2018 `NOR40147716`). Für Taten
  vor dem 1. Juli 2013 gilt eine andere Frist (Fassung bis 30. Juni 2013, `NOR40104721`). Nicht gerechnet, weil keine Tatzeit eingegeben wird.
* VStG § 22 (Zusammentreffen strafbarer Handlungen, `NOR40147707`): Trifft ein Tatbestand des § 14 mit einem anderen zusammen, rechnet das Modell
  jeden Tatbestand für sich. Die Strafe bei Zusammentreffen ist nicht modelliert.
* Strafbemessung (VStG § 19): nicht gelesen, nicht modelliert.
* Schuld und Rechtfertigung bei § 14: nicht modelliert; ein `ja` ist nur der Tatbestand als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 3, 8, 12, 14, 18 Bundes-Umwelthaftungsgesetz (BUHG) | `dreissig_jahre_am_jahrestag`, `zusammenhang_nie_ja`, `gerichtlich_nicht_nach_gesetz`

namespace AustrianLawLean.BUHG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Inkrafttreten des Gesetzes (Fassungsdatum des RIS, siehe Kopf). -/
def inkrafttreten : Datum := ⟨2009, 6, 20⟩

/-- § 18 Z 3: „mehr als 30 Jahre vergangen“ seit der Emission (Jahrestag zählt noch nicht). -/
def mehrAlsDreissigJahre (emission heute : Datum) : Bool :=
  Datum.lt (emission.plusJahre 30) heute

/-- § 18 Z 1 bis 3 zusammen. `ja`: nicht durch § 18 ausgeschlossen (nicht schon anwendbar), `nein`: ausgeschlossen, `offen`: die
    Tatfrage in Z 2 ist offen, eine andauernde Emission reicht in die Zeit vor einer Grenze zurück, oder `emission` liegt nach `heute`.
    `emission` ist der Tag der Emission, bei andauernder Emission ihr Beginn. Der Schlussteil (Wasserkörper) ist nicht modelliert.
    @key 20006304/p18/t1
    @nicht-modelliert 20006304/p18/s1: Wasserkörper nach Richtlinie 2000/60/EG; Ausgangszustand 30. April 2007, kein Betrag oder Frist
    @key 20006304/p18/z1
    @key 20006304/p18/z2
    @key 20006304/p18/z3 -/
def uebergangAnwendbar (emission heute : Datum) (dauertAn : Bool) (taetigkeitVorInkraftBeendet : Wertung) : Wertung :=
  if Datum.lt heute emission then offen
  else if Datum.lt emission inkrafttreten then (if dauertAn then offen else nein)
  else if mehrAlsDreissigJahre emission heute then (if dauertAn then offen else nein)
  else nicht taetigkeitVorInkraftBeendet

/-- Satz: Eine abgeschlossene Emission vor dem Inkrafttreten schließt das Gesetz aus, unabhängig von allen anderen Eingaben.
    @key 20006304/p18/z1 -/
theorem vor_inkraft_ausgeschlossen (emission heute : Datum) (t : Wertung)
    (h : Datum.lt emission inkrafttreten = true) (hh : Datum.lt heute emission = false) :
    uebergangAnwendbar emission heute false t = nein := by
  simp [uebergangAnwendbar, h, hh]

/-- Satz: Am Jahrestag der Emission ist die 30-Jahre-Grenze des § 18 Z 3 noch nicht überschritten,
    am Tag danach schon (Zählweise: Annahme im Kopf). Beispiel: Emission am 1. März 2010.
    @key 20006304/p18/z3 -/
theorem dreissig_jahre_am_jahrestag :
    mehrAlsDreissigJahre ⟨2010, 3, 1⟩ ⟨2040, 3, 1⟩ = false ∧
    mehrAlsDreissigJahre ⟨2010, 3, 1⟩ ⟨2040, 3, 2⟩ = true := by
  decide

/-- Beispiel (nicht leer): Eine Emission am 1. März 2010, Stand 2. März 2040, Tätigkeit beendet ist `offen`:
    das Ergebnis ist `nein`, weil Z 3 feststeht. -/
example : uebergangAnwendbar ⟨2010, 3, 1⟩ ⟨2040, 3, 2⟩ false offen = nein := by
  decide

/-- Beispiel (nicht leer): Emission 1. Juli 2012, Tätigkeit nachweislich vor dem 20. Juni 2009 beendet, Stand 2026: `nein`. -/
example : uebergangAnwendbar ⟨2012, 7, 1⟩ ⟨2026, 12, 29⟩ false ja = nein := by
  decide

/-- Beispiel (nicht leer): Emission 1. Juli 2012, Tätigkeit nicht beendet, Stand 2026: `ja`. -/
example : uebergangAnwendbar ⟨2012, 7, 1⟩ ⟨2026, 12, 29⟩ false nein = ja := by
  decide

/-- Beispiele (nicht leer): andauernde Emission seit 2005; Emissionstag nach dem Prüfungstag. -/
example : uebergangAnwendbar ⟨2005, 1, 1⟩ ⟨2026, 12, 29⟩ true nein = offen ∧
    uebergangAnwendbar ⟨2027, 1, 1⟩ ⟨2026, 12, 29⟩ false nein = offen := by
  decide

/-- Eine andauernde Emission, die mehr als 30 Jahre zurückreicht, bleibt offen. -/
example : uebergangAnwendbar ⟨2010, 3, 1⟩ ⟨2040, 3, 2⟩ true nein = offen := by decide

/-- § 2 Abs 2: Ohne festgestellten Zusammenhang ist das Gesetz bei nicht klar abgegrenzter Verschmutzung (`nichtKlarAbgegrenzt`) nicht anzuwenden.
    Mit ihm ist das Gesetz nicht schon anzuwenden: die übrigen Voraussetzungen fehlen noch (`offen`).
    @key 20006304/p2/abs2
    @nicht-modelliert 20006304/p2/abs1: Anwendungsbereich nach Anhang 1; Eingabe des Aufrufers, keine Liste
    @nicht-modelliert 20006304/p2/abs3: weitergehende Verpflichtungen nach Unionsrecht und Verordnungen; kein Rechenergebnis
    @nicht-modelliert 20006304/p2/abs4: Schadenersatzrecht bleibt unberührt; Zivilrecht nicht modelliert -/
def zusammenhangNoetig (nichtKlarAbgegrenzt festgestellt : Wertung) : Wertung :=
  match nichtKlarAbgegrenzt, festgestellt with
  | ja, nein => nein
  | _, _ => offen

/-- Satz: „Nur wenn“ ist eine notwendige Bedingung; `ja` ergibt nie ein `ja` für die Anwendung.
    @key 20006304/p2/abs2 -/
theorem zusammenhang_nie_ja (u w : Wertung) : zusammenhangNoetig u w ≠ ja := by
  cases u <;> cases w <;> decide

/-- Beispiele (nicht leer): nicht klar abgegrenzt ohne Zusammenhang; klar abgegrenzt. -/
example : zusammenhangNoetig ja nein = nein ∧ zusammenhangNoetig nein nein = offen := by
  decide

/-- § 3 Abs 1 bis 3: Ausnahmen vom Anwendungsbereich. `ja` heißt „ausgenommen“. Die Eingaben sind Tatsachen mit Beweisergebnis.
    @key 20006304/p3/abs1
    @key 20006304/p3/abs2
    @key 20006304/p3/abs3 -/
def ausgenommen (kriegOderTerror naturereignis atomhaftung landesverteidigungOderKatastrophen : Wertung) : Wertung :=
  oder (oder (oder kriegOderTerror naturereignis) atomhaftung) landesverteidigungOderKatastrophen

/-- Beispiel (nicht leer): Ein Naturereignis allein genügt für die Ausnahme; keine der anderen Ausnahmen ist nötig. -/
example : ausgenommen nein ja nein nein = ja := by
  decide

/-- Beispiele (nicht leer): keine Ausnahme; noch nicht geklärt. -/
example : ausgenommen nein nein nein nein = nein ∧ ausgenommen nein offen nein nein = offen := by
  decide

/-- § 8 Abs 3: Der Betreiber trägt die Kosten nicht, wenn er nachweist, dass Z 1 oder Z 2 vorliegt.
    `drittVerursacht` und `vorkehrungGetroffen` und `ohneGewaesserverunreinigung` bilden Z 1 zusammen;
    `behoerdenAuftrag` und `nichtEigeneEmission` bilden Z 2 zusammen. `ja` heißt „Kosten nicht zu tragen“.
    @key 20006304/p8/abs3/satz1
    @key 20006304/p8/abs3/z1
    @key 20006304/p8/abs3/z2
    @nicht-modelliert 20006304/p8/abs3/s1: Ersatzanspruch des Betreibers und Entscheidung mit Bescheid; das Modell gibt nur die Befreiung
    @nicht-modelliert 20006304/p8/abs1: Kostenumfang nach § 4 Z 12 und Verordnungsermächtigung; kein Betrag im Gesetz
    @nicht-modelliert 20006304/p8/abs2: Sicherheitsleistung in Höhe des geschätzten Aufwands; kein Ergebnis über eine Schwelle
    @nicht-modelliert 20006304/p8/abs4: Rechtsnachfolge bei Gesamtrechtsnachfolge; Rechtsfolge ohne Schwelle
    @nicht-modelliert 20006304/p8/abs5: Eigentümer als Kostenschuldner; Voraussetzungen als Eingaben nicht modelliert
    @nicht-modelliert 20006304/p8/abs6: Zivilrechtlicher Anspruch Dritten gegenüber bleibt unberührt
    @nicht-modelliert 20006304/p8/abs7: Parteistellung des Bundes; Verfahrensregel -/
def kostenbefreit (drittVerursacht vorkehrungGetroffen ohneGewaesserverunreinigung
    behoerdenAuftrag nichtEigeneEmission : Wertung) : Wertung :=
  let z1 := und (und drittVerursacht vorkehrungGetroffen) ohneGewaesserverunreinigung
  let z2 := und behoerdenAuftrag nichtEigeneEmission
  oder z1 z2

/-- Beispiel (nicht leer): Ein Dritter allein, ohne getroffene Vorkehrungen, befreit nicht (Z 1 fehlt; Z 2 ist nicht gegeben).
    @key 20006304/p8/abs3/z1 -/
example : kostenbefreit ja nein ja nein nein = nein := by
  decide

/-- Beispiel (nicht leer): Eine Behördenanordnung, die nicht auf eigenen Emissionen beruht, befreit (Z 2). -/
example : kostenbefreit nein nein nein ja ja = ja := by
  decide

/-- Beispiel (nicht leer): Ein Auftrag wegen eigener Emission befreit nicht (Z 2 fehlt, Z 1 ist nicht nachgewiesen). Ergebnis `nein`. -/
example : kostenbefreit nein nein nein ja nein = nein := by
  decide

/-- Beispiel (nicht leer): Z 1 mit allen drei Merkmalen befreit. -/
example : kostenbefreit ja ja ja nein nein = ja := by
  decide

/-- Strafgruppen des § 14 Abs 1 bis 3 (eine Verwaltungsübertretung je Tatbestand).
    @key 20006304/p14/abs1/satz1
    @key 20006304/p14/abs3/satz1
    @key 20006304/p14/abs1/z1
    @key 20006304/p14/abs1/z2
    @key 20006304/p14/abs2
    @key 20006304/p14/abs3/z1
    @key 20006304/p14/abs3/z2
    @key 20006304/p14/abs3/z3
    @key 20006304/p14/abs3/z4 -/
inductive Tatbestand where
  /-- § 14 Abs 1 Z 1: Verständigung der Behörde nicht oder nicht unverzüglich (§ 5 Abs 2, § 6 Abs 1 Z 1). -/
  | verstaendigung
  /-- § 14 Abs 1 Z 2: Duldungspflichten verletzt (§ 5 Abs 5, § 6 Abs 4, § 7 Abs 4). -/
  | duldung
  /-- § 14 Abs 2: Auskünfte nicht erteilt oder Kontrollen behindert (§ 5 Abs 3, § 6 Abs 2). -/
  | auskunft
  /-- § 14 Abs 3 Z 1: Vermeidungsmaßnahmen nicht unverzüglich ergriffen (§ 5 Abs 1). -/
  | vermeidung
  /-- § 14 Abs 3 Z 2: Vorkehrungen nach § 6 Abs 1 Z 2 nicht unverzüglich getroffen. -/
  | vorkehrung
  /-- § 14 Abs 3 Z 3: Sanierungsmaßnahmen nicht unverzüglich ermittelt oder angezeigt (§ 6 Abs 1 Z 3, § 7 Abs 1). -/
  | anzeige
  /-- § 14 Abs 3 Z 4: Sanierungsmaßnahmen nach § 7 nicht ergriffen. -/
  | sanierung
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent (`bis zu`): 3 500 Euro, 15 000 Euro, 35 000 Euro (§ 14 Abs 1, 2, 3).
    Die Fassung seit 2009 ist im RIS ohne frühere Fassung. -/
def hoechststrafeCent : Tatbestand → Nat
  | .verstaendigung => 350000
  | .duldung => 350000
  | .auskunft => 1500000
  | .vermeidung => 3500000
  | .vorkehrung => 3500000
  | .anzeige => 3500000
  | .sanierung => 3500000

/-- Satz: Die Auskunftspflicht nach Abs 2 hat einen anderen Höchstbetrag als die Vermeidungs- und Sanierungspflichten (Abs 3).
    Ausgewiesen: beide Werte stehen im Gesetz, der Satz rechnet sie nur gegeneinander aus.
    @key 20006304/p14/abs2 -/
theorem auskunft_unter_vermeidung : hoechststrafeCent .auskunft < hoechststrafeCent .vermeidung := by
  decide

/-- Die Höchstbeträge je Tatbestand: 3 500, 15 000 und 35 000 Euro. -/
example : [Tatbestand.verstaendigung, .duldung, .auskunft, .vermeidung, .vorkehrung, .anzeige, .sanierung].map hoechststrafeCent =
    [350000, 350000, 1500000, 3500000, 3500000, 3500000, 3500000] := by decide

/-- § 14 Abs 4: Ein gerichtlich strafbarer Tatbestand verdrängt den Tatbestand dieses Gesetzes. `ja` heißt nur: der Tatbestand ist nicht
    verdrängt, nicht: die Person wird bestraft (Schuld und Rechtfertigung sind nicht modelliert).
    `tatbestand` sagt, ob ein Tatbestand des § 14 Abs 1 bis 3 erfüllt ist, `gerichtlichStrafbar`, ob die Tat zugleich gerichtlich
    strafbar ist.
    @key 20006304/p14/abs4 -/
def tatbestandNichtVerdraengt (tatbestand gerichtlichStrafbar : Wertung) : Wertung :=
  und tatbestand (nicht gerichtlichStrafbar)

/-- Satz: Erfüllt die Tat einen gerichtlichen Tatbestand, ist sie nach diesem Gesetz nicht zu bestrafen.
    @key 20006304/p14/abs4 -/
theorem gerichtlich_nicht_nach_gesetz (t : Wertung) : tatbestandNichtVerdraengt t ja = nein := by
  cases t <;> rfl

/-- Satz: Solange offen ist, ob die Tat gerichtlich strafbar ist, bleibt die Verwaltungsstrafe offen. Ausgewiesen: entfaltet nur die Definition.
    @key 20006304/p14/abs4 -/
theorem gerichtlich_offen_bleibt_offen : tatbestandNichtVerdraengt ja offen = offen := rfl

/-- Beispiel (nicht leer): Tatbestand erfüllt und nicht gerichtlich strafbar. -/
example : tatbestandNichtVerdraengt ja nein = ja := rfl

/-! ## Parteistellung durch Erklärung (§ 12 Z 2) -/

/-- § 12 Z 2: Die Erklärung, am Verfahren als Partei teilzunehmen, ist binnen zwei Wochen nach der Veröffentlichung nach § 7 Abs 3
    (`veroeffentlicht`) abzugeben. Ein Ende an einem freien Tag rückt nach § 33 Abs 2 AVG oder Art 5 EuFrÜb (**Lesart**: die
    Verfahrensfrist läuft im Verwaltungsverfahren; unterscheiden sich beide, `offen`); im Frühjahr 2020 unterbrochene Fristen
    beginnen am 1. Mai 2020 neu (§ 1 Abs 1 COVID-19-VwBG). Vor dem 20. Juni 2009 und vor der Veröffentlichung `offen`.
    `tag` ist der Tag, an dem die Erklärung rechtzeitig abgegeben sein muss (Eingang oder Postaufgabe, § 33 Abs 3 AVG: Eingabe). -/
def erklaerungFrist (veroeffentlicht tag : Datum) : Wertung :=
  if Datum.lt veroeffentlicht inkrafttreten || Datum.lt tag veroeffentlicht then offen
  else GrundverkehrFrist.antragsfristAnhaengig veroeffentlicht (veroeffentlicht.plusTage 14)
    (GrundverkehrFrist.covidNeubeginn.plusTage 14) tag

/-- § 12 Z 2: Parteistellung in den Verfahren nach § 6 und § 7 Abs 2 haben die in § 11 Abs 1 genannten Personen und Organisationen,
    die fristgerecht schriftlich erklärt haben, teilzunehmen. `imVerfahren` sagt, ob es ein solches Verfahren ist, `imKreis`, ob die
    Person in § 11 Abs 1 genannt ist. `ja` heißt: Parteistellung nach Z 2; `nein`: nicht nach Z 2 (Z 1 bleibt möglich).
    @key 20006304/p12/z2
    @nicht-modelliert 20006304/p12/t1: Einleitungssatz; Parteistellung neben dem Betreiber
    @nicht-modelliert 20006304/p12/z1: Umweltbeschwerde nach § 11 Abs 1; Eingabe, keine Frist -/
def parteistellungZ2 (imVerfahren imKreis : Wertung) (schriftlich : Bool) (veroeffentlicht tag : Datum) : Wertung :=
  und (und imVerfahren (und imKreis (Wertung.ofBool schriftlich))) (erklaerungFrist veroeffentlicht tag)

/-- Zwei Wochen ab Samstag, 6. Juni 2026: Das Ende ist Samstag, 20. Juni, die Erklärung am Montag, 22. Juni, noch rechtzeitig.
    Am 24. Dezember 2026 (Donnerstag) als Ende unterscheiden sich die Regeln. Vor der Veröffentlichung `offen`.
    @key 20006304/p12/z2 -/
theorem buhg_erklaerung_grenzen :
    erklaerungFrist ⟨2026, 6, 6⟩ ⟨2026, 6, 22⟩ = ja ∧ erklaerungFrist ⟨2026, 6, 6⟩ ⟨2026, 6, 23⟩ = nein ∧
    erklaerungFrist ⟨2026, 12, 10⟩ ⟨2026, 12, 24⟩ = ja ∧ erklaerungFrist ⟨2026, 12, 10⟩ ⟨2026, 12, 28⟩ = offen ∧
    erklaerungFrist ⟨2026, 12, 10⟩ ⟨2026, 12, 29⟩ = nein ∧ erklaerungFrist ⟨2026, 6, 6⟩ ⟨2026, 6, 5⟩ = offen ∧
    erklaerungFrist ⟨2009, 6, 19⟩ ⟨2009, 6, 22⟩ = offen ∧ erklaerungFrist ⟨2009, 6, 20⟩ ⟨2009, 7, 4⟩ = ja ∧
    erklaerungFrist ⟨2020, 3, 20⟩ ⟨2020, 5, 15⟩ = offen ∧ erklaerungFrist ⟨2020, 3, 20⟩ ⟨2020, 6, 30⟩ = nein := by
  decide +kernel

/-- Am Tag der Veröffentlichung selbst ist die Erklärung rechtzeitig; im Frühjahr 2020 endet die neue Frist am 15. Mai 2020. -/
example : erklaerungFrist ⟨2026, 6, 6⟩ ⟨2026, 6, 6⟩ = ja ∧ erklaerungFrist ⟨2020, 3, 20⟩ ⟨2020, 5, 16⟩ = nein := by
  decide +kernel

/-- Parteistellung nach Z 2 nur mit allen Voraussetzungen. -/
example : parteistellungZ2 ja ja true ⟨2026, 6, 6⟩ ⟨2026, 6, 19⟩ = ja ∧ parteistellungZ2 ja ja false ⟨2026, 6, 6⟩ ⟨2026, 6, 19⟩ = nein ∧
    parteistellungZ2 ja nein true ⟨2026, 6, 6⟩ ⟨2026, 6, 19⟩ = nein ∧ parteistellungZ2 nein ja true ⟨2026, 6, 6⟩ ⟨2026, 6, 19⟩ = nein ∧
    parteistellungZ2 ja offen true ⟨2026, 6, 6⟩ ⟨2026, 6, 19⟩ = offen ∧ parteistellungZ2 ja ja true ⟨2026, 6, 6⟩ ⟨2026, 6, 23⟩ = nein := by
  decide +kernel

/-- Randtag (nach dem Modell nachgerechnet): Die Emission am letzten Tag vor dem Inkrafttreten ist ausgeschlossen, am ersten Tag nicht. -/
example : uebergangAnwendbar ⟨2009, 6, 19⟩ ⟨2026, 12, 29⟩ false nein = nein := by
  decide

/-- Randtag (nach dem Modell nachgerechnet): Die Emission am Tag des Inkrafttreten ist nicht ausgeschlossen. -/
example : uebergangAnwendbar ⟨2009, 6, 20⟩ ⟨2026, 12, 29⟩ false nein = ja := by
  decide

/-- Randtag (nach dem Modell nachgerechnet): Am 30. Jahrestag (20. Juni 2039) ist die Frist des § 18 Z 3 noch nicht überschritten, am 21. Juni 2039 schon. -/
example : uebergangAnwendbar ⟨2009, 6, 20⟩ ⟨2039, 6, 20⟩ false nein = ja ∧
    uebergangAnwendbar ⟨2009, 6, 20⟩ ⟨2039, 6, 21⟩ false nein = nein := by
  decide

end AustrianLawLean.BUHG
