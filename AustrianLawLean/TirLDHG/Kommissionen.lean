import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LehrerDiensthoheit.Sperren

/-!
# Tiroler Lehrer-Diensthoheitsgesetz 2014: Leistungsfeststellungs- und Disziplinarkommission (Sperre, Ruhen, Ende, Beschluss)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Lehrer-Diensthoheitsgesetz 2014, Tiroler (Gesetzesnummer 20000562), geltende Fassung am 30. Dezember 2026 (Text aus dem
Zwischenspeicher des Projekts, Sammelabruf der Gruppe, 30. Dezember 2026). Dokumentnummern der modellierten Paragraphen (geltende
Fassung): § 13 `LTI40041349` (seit 1. 1. 2019), § 14 `LTI40041350` (seit 1. 1. 2019), § 15 `LTI40036440` (seit 1. 1. 2015), § 17
`LTI40054385` (seit 1. 6. 2026; die Fassung 1. 1. 2024 bis 31. 5. 2026 ist im Text von § 17 Abs 1 bis 6 gleich, abgesehen von der Zitierung in Abs 4.)

## Geltungsbeginn

* **§ 13 und § 14** gelten in der Fassung seit 1. Jänner 2019. Für ein Datum davor gibt `strafSperreTir` `offen` aus; die Fassung von 2015 bis
  2018 ist nicht abgeglichen.
* **§ 15** gilt in der Fassung seit 1. Jänner 2015 (keine spätere Änderung im RIS aufgeführt).
* **Übergang (§ 35 Abs 2 und 5):** Die Funktionsdauer der nach dem Tiroler Landeslehrer-Diensthoheitsgesetz 1998 bestellten Mitglieder der
  Leistungsfeststellungskommissionen endete am 31. Dezember 2014 (Abs 2). Die Mitglieder der Disziplinarkommission blieben für die restliche
  Funktionsdauer bis zur Bestellung der neuen Mitglieder im Amt (Abs 5). `ruhtFestgestellt`, `endetFestgestellt` und
  `funktionsdauerEndeLesart` prüfen nicht, wann bestellt wurde; sie geben den Text der geltenden Fassung wieder.
* **§ 17** gilt in der Fassung seit 1. Jänner 2024; der Text von Abs 1 bis 6 ist bis heute gleich. Vor dem 1. Jänner 2024 ist nichts
  abgeglichen: Die Funktionen `beschlussfaehigAlleTir`, `beschlussMehrheitTir`, `umlaufLfGiltAlsAblehnung` und `entlassungEinstimmigTir`
  geben vor diesem Tag `offen` aus.

## Zitate

* **§ 13 Abs 1:** „Gegen die von der Landesregierung zu bestellenden und die von der Bildungsdirektion und von den gesetzlich anerkannten Kirchen
  und Religionsgesellschaften zu entsendenden Mitglieder und Ersatzmitglieder der Leistungsfeststellungskommission und der Disziplinarkommission
  darf innerhalb der letzten drei Jahre keine Disziplinarstrafe verhängt worden sein.“
* **§ 13 Abs 2:** „Die auf Vorschlag der Zentralausschüsse zu bestellenden Mitglieder und Ersatzmitglieder … müssen Landeslehrer des Dienststandes
  sein.“
* **§ 13 Abs 3 und 4:** Keine gleichzeitige Tätigkeit als fachkundiger Laienrichter oder Ersatzrichter in einem Senat des
  Landesverwaltungsgerichts, der mit der Durchführung derselben Verfahrensart betraut ist.
* **§ 14:** „Die Funktionsdauer … beträgt fünf Jahre. Die Mitglieder und Ersatzmitglieder bleiben auch nach dem Ablauf der Funktionsdauer bis zur
  Bestellung oder Entsendung der neuen Mitglieder bzw. Ersatzmitglieder im Amt.“
* **§ 15 Abs 1:** „Die Mitgliedschaft bzw. Ersatzmitgliedschaft … ruht: a) ab der Einleitung eines Disziplinarverfahrens bis zu dessen rechtskräftigem
  Abschluss, b) während der Zeit der Suspendierung, der Außerdienststellung oder der Ableistung des Präsenz-, Ausbildungs- oder Zivildienstes und
  c) während eines Urlaubs oder sonstiger Zeiten, in denen keine Pflicht zur Dienstleistung besteht, jeweils in der Dauer von mehr als drei Monaten.“
* **§ 15 Abs 2:** Die Mitgliedschaft endet mit der Abberufung, mit der Bestellung der neuen Mitglieder nach dem Ablauf der Funktionsdauer, mit der
  rechtskräftigen Verhängung einer Disziplinarstrafe, mit dem Ausscheiden aus dem Dienststand, durch Verzicht oder wenn der Landeslehrer nicht
  mehr der Schulart zugewiesen ist, für die die Bestellung erfolgt ist.
* **§ 17 Abs 3:** „… Erfolgt keine Stimmabgabe binnen offener Frist, so gilt dies als Ablehnung.“
* **§ 17 Abs 5:** „Die Senate der Leistungsfeststellungskommission und der Disziplinarkommission sind nur bei Anwesenheit aller Mitglieder
  beschlussfähig. Der Vorsitzende hat seine Stimme als letzter abzugeben. Stimmenthaltung ist nicht zulässig. Die Beschlussfassung erfolgt mit
  einfacher Stimmenmehrheit. Die Disziplinarstrafe der Entlassung darf von der Disziplinarkommission nur einstimmig verhängt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Lesart Laienrichter (§ 13 Abs 3 und 4):** Die Unvereinbarkeit ist eine Tatsache der Eingabe: Laienrichter oder Ersatzrichter in einem Senat,
  der mit derselben Verfahrensart betraut ist. Ob der Senat so betraut ist, prüft das Modell nicht.
* **Lesart Umlauf (§ 17 Abs 3):** Die Frist ist ein Tag, der als letzter Tag der Frist zählt; am Tag danach gilt das Schweigen als Ablehnung.
  Fällt er auf ein Wochenende oder einen Feiertag, bleibt es bis zum nächsten Werktag `offen` (`Grundlagen.Fristende.endeAvgOderArt5`, weil am Ende
  eine Handlung hängt). Wurde der Antrag nicht allen übrigen Mitgliedern zugeleitet, nennt der Satz keine Folge: `offen`. Der Satz gilt nach
  § 17 Abs 3 für die Leistungsfeststellungskommission; für die Disziplinarkommission gilt er nur über § 17 Abs 4 und für die dort genannten
  Beschlüsse, nicht modelliert.
* **Lesart Mehrheit ohne Regel (§ 17 Abs 5):** Der Satz nennt ‚einfache Stimmenmehrheit‘ und sonst keine Regel für Gleichstand. Bei Gleichstand
  sagt das Gesetz nichts: `offen`.

## Befunde

* **Beschlussfähig nur mit allen Mitgliedern, nie sicher.** `beschlussfaehigAlleTir` liefert bei fehlendem Mitglied `nein`, bei vollständiger
  Besetzung `offen`: Der Satz nennt die Anwesenheit aller als notwendige Bedingung, nicht als hinreichende (`beschlussfaehig_nie_ja`, ausgewiesen: folgt aus der Definition).
* **Enthaltung ist unzulässig, Gleichstand nicht geregelt.** Der Satz über die Stimmenthaltung wirkt bei der Abstimmung selbst, das Modell hat
  dafür keinen Ausgang. Ein Gleichstand gibt `offen`.
* **Einstimmigkeit bei der Entlassung.** Die Entlassung ist ausgeschlossen, sobald eine Gegenstimme vorliegt (`einstimmigEntlassung`, siehe
  `Sperren`).
* **Dreijahressperre:** Vor dem Ablauf der drei Jahre nach einer Disziplinarstrafe `nein`; danach `offen` (`Sperren.strafSperreWertung`).
* **Ruhen und Ende hängen nur an Tatsachen:** `ruhtFestgestellt` und `endetFestgestellt` geben `true`, wenn eine Bedingung des § 15 Abs 1
  beziehungsweise Abs 2 als Tatsache eingegeben ist; eine Wertung verlangen diese Absätze nicht.

## Rechtsprechung

Suche im RIS am 30. 12. 2026. Unter dem Titel ‚Tiroler Lehrer-Diensthoheitsgesetz‘ ist kein Rechtssatz abgelegt (VwGH, LVwG, VfGH). Das
Stichwort ‚Umlaufbeschluss‘ brachte beim LVwG 51 und beim VwGH 66 Treffer, nicht gelesen. Die Auslegung beruht auf dem Wortlaut. Die Normsuche nach dem Gesetz unter ‚LDHG Tir 2014‘ (VwGH, LVwG, VfGH; 30. Dezember 2026) blieb ohne Treffer; sie unterscheidet keine
Paragraphen. Entscheidungen unter anderer Bezeichnung können fehlen.

## Nicht modelliert

* **§ 1 bis § 12 (Begriffe, Dienstbehörden, Mitwirkung, Disziplinarbehörden, Disziplinaranwalt, Religionslehrer):** Zuständigkeiten und Besetzung.
  Stellvertreter, Berichtsstelle und die Vorschlagsfristen (§ 3, § 5, § 6 Abs 3, § 10 Abs 3) stehen in `TirLDHG.Stellvertretung`.
* **§ 13 Abs 2 bis 4 (Dienststand, Laienrichter):** nur die beiden Tatsachen als Eingaben (`dienststandWertung`, `laienrichterWertung`), keine weiteren Regeln.
* **§ 14 (Verlängerung nach Ablauf der Funktionsdauer):** nur `funktionsdauerEndeLesart`; das Ende des Amtes hängt an der Neubestellung, die
  das Modell nicht kennt.
* **§ 15 Abs 4 (Ersatzbestellung bei vorzeitigem Ende):** Die Ersatzbestellung ist nicht gerechnet. **§ 15 Abs 3 (Abberufung aus wichtigem Grund):** Abberufung nach Abs 3 ist eine Wertung der
  Pflichtverletzung und bleibt offen.
* **§ 16 (Weisungsfreiheit, Aufsicht), § 17 Abs 1, 2, 6 (Einberufung, Videokonferenz, Kanzlei):** Verfahrensregeln ohne Rechtsfolge im Modell.
* **§§ 20 bis 33:** eigene Module (`TirLDHG.Gleichbehandlung`, `TirLDHG.Sicherheit`, `TirLDHG.Naturalwohnungen`); §§ 24 bis 26 in `TirLDHG.Rechtsstellung`.
-/

-- Modultabelle: §§ 13, 14, 15, 17 Lehrer-Diensthoheitsgesetz 2014 (Tirol) | `beschlussfaehig_nie_ja`

namespace AustrianLawLean.TirLDHG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der Fassung von § 13 und § 14 (seit 1. Jänner 2019; Dokumentnummern `LTI40041349`, `LTI40041350`). -/
def geltungsbeginnBis2019 : Datum := ⟨2019, 1, 1⟩

/-- Geltungsbeginn des hier gerechneten Textes von § 17: 1. Jänner 2024 (Fassung `LTI40049888`; die geltende Fassung seit 1. Juni 2026 ist
    `LTI40054385`). -/
def geltungsbeginn17 : Datum := ⟨2024, 1, 1⟩

/-- Strafsperre nach § 13 Abs 1 (Fassung seit 1. 1. 2019): vor diesem Tag `offen`, sonst die gemeinsame Sperre aus `Sperren`.
    @key 20000562/p13@LTI40041349/abs1 -/
def strafSperreTir (strafe am : Datum) : Wertung :=
  AustrianLawLean.LehrerDiensthoheit.Sperren.strafSperreWertung geltungsbeginnBis2019 strafe am

/-- Ausgewiesen: Eine Strafe am 1. Juni 2024 sperrt eine Bestellung am 1. Juli 2026 (`nein`, Fassung seit 2019). -/
example : strafSperreTir ⟨2024, 6, 1⟩ ⟨2026, 7, 1⟩ = .nein := by decide

/-- Ausgewiesen: Vor dem 1. Jänner 2019 bleibt es bei `offen`, die Fassung ist dort nicht abgeglichen. -/
example : strafSperreTir ⟨2015, 6, 1⟩ ⟨2018, 7, 1⟩ = .offen := by decide

/-- Funktionsdauer (§ 14): Fünf Jahre ab dem Beginn `beginn`. Lesart: Der erste Tag nach der Dauer ist der Tag, der fünf Jahre
    (60 Monate) nach dem Beginn liegt. Ab dann bleiben die Mitglieder bis zur Neubestellung im Amt; das modelliert diese Funktion nicht.
    @key 20000562/p14@LTI40041350/t1/satz1 -/
def funktionsdauerEndeLesart (beginn : Datum) : Datum :=
  Datum.plusMonate beginn 60

/-- Ausgewiesen: Bei einer Funktionsperiode ab dem 1. Jänner 2019 ist der 1. Jänner 2024 der erste Tag nach der Dauer. -/
example : funktionsdauerEndeLesart ⟨2019, 1, 1⟩ = ⟨2024, 1, 1⟩ := by decide

/-- Ruhen (§ 15 Abs 1): Tatsachen aus dem Dienstverhältnis. Ohne Voreinstellung; jedes Feld ist eine Eingabe. -/
structure Ruhefakten where
  /-- Lit a: Ein Disziplinarverfahren ist eingeleitet und nicht rechtskräftig abgeschlossen. -/
  disziplinarverfahrenOffen : Bool
  /-- Lit b: Suspendierung oder Außerdienststellung. -/
  suspendiertOderAusser : Bool
  /-- Lit b: Präsenz-, Ausbildungs- oder Zivildienst (ohne Dauerbedingung). -/
  praesenzAusbildungOderZivil : Bool
  /-- Lit c: Urlaub oder sonstige dienstfreie Zeit, die länger als drei Monate dauert. -/
  urlaubOderFreiUeberDreiMonate : Bool

/-- Ruht die Mitgliedschaft nach § 15 Abs 1? Ja, wenn eine der vier Eingaben vorliegt (lit a bis c, lit b in zwei Feldern).
    @key 20000562/p15@LTI40036440/abs1 -/
def ruhtFestgestellt (f : Ruhefakten) : Bool :=
  f.disziplinarverfahrenOffen || f.suspendiertOderAusser || f.praesenzAusbildungOderZivil || f.urlaubOderFreiUeberDreiMonate

/-- Ausgewiesen: Ein Urlaub von vier Monaten lässt die Mitgliedschaft ruhen. -/
example : ruhtFestgestellt ⟨false, false, false, true⟩ = true := rfl

/-- Ausgewiesen: Ohne eine der vier Tatsachen ruht sie nicht (ob ein Urlaub länger als drei Monate dauert, ist Eingabe). -/
example : ruhtFestgestellt ⟨false, false, false, false⟩ = false := rfl

/-- Ende (§ 15 Abs 2): Tatsachen aus dem Gesetz. Ohne Voreinstellung. -/
structure Endefakten where
  /-- Lit a: Abberufung nach § 15 Abs 3. -/
  abberufen : Bool
  /-- Lit b: Bestellung der neuen Mitglieder nach dem Ablauf der Funktionsdauer. -/
  neuBestelltNachAblauf : Bool
  /-- Lit c: rechtskräftige Verhängung einer Disziplinarstrafe. -/
  disziplinarstrafeRechtskraeftig : Bool
  /-- Lit d: Ausscheiden aus dem Dienststand. -/
  ausDemDienststand : Bool
  /-- Lit e: Verzicht. -/
  verzicht : Bool
  /-- Lit f: nicht mehr der Schulart zugewiesen, für die die Bestellung erfolgt ist. -/
  nichtMehrSchulart : Bool

/-- Endet die Mitgliedschaft nach § 15 Abs 2? Ja, wenn einer der sechs Gründe als Tatsache vorliegt.
    @key 20000562/p15@LTI40036440/abs2 -/
def endetFestgestellt (f : Endefakten) : Bool :=
  f.abberufen || f.neuBestelltNachAblauf || f.disziplinarstrafeRechtskraeftig || f.ausDemDienststand || f.verzicht || f.nichtMehrSchulart

/-- Ausgewiesen: Der Verzicht beendet die Mitgliedschaft. -/
example : endetFestgestellt ⟨false, false, false, false, true, false⟩ = true := rfl

/-- Ausgewiesen: Ohne einen der sechs Gründe endet sie nicht. -/
example : endetFestgestellt ⟨false, false, false, false, false, false⟩ = false := rfl

/-- Dienststand (§ 13 Abs 2): Die auf Vorschlag der Zentralausschüsse zu bestellenden Mitglieder müssen Landeslehrer des Dienststandes sein (Eingabe: ob die Person das ist).
    Ist das nicht so, ist die Bestellung ausgeschlossen (`nein`); sonst bleibt es `offen`.
    @key 20000562/p13@LTI40041349/abs2 -/
def dienststandWertung (imDienststand : Bool) : Wertung :=
  if imDienststand then .offen else .nein

/-- Ausgewiesen: Ein Landeslehrer im Ruhestand kann auf Vorschlag nicht bestellt werden. -/
example : dienststandWertung false = .nein := rfl

/-- Die Unvereinbarkeit mit einem Laienrichteramt (§ 13 Abs 3 und 4) ist eine Ausschlussbedingung: Liegt sie vor, `nein`; sonst `offen`.
    @key 20000562/p13@LTI40041349/abs3-4 -/
def laienrichterWertung (gleichzeitigLaienrichter : Bool) : Wertung :=
  if gleichzeitigLaienrichter then .nein else .offen

/-- Ausgewiesen: Ein gleichzeitiges Laienrichteramt im Senat derselben Verfahrensart schließt die Bestellung aus. -/
example : laienrichterWertung true = .nein := rfl

/-- Beschlussfähigkeit (§ 17 Abs 5 Satz 1): nur bei Anwesenheit aller Mitglieder. Fehlt eines, `nein`; per Video
    Zugeschaltete zählen nach Abs 2 lit a als anwesend und gehören in `anwesend`. Die Funktion betrifft eine Sitzung, nicht den Umlauf. Sind alle da, bleibt es `offen`,
    denn der Satz nennt die Anwesenheit aller als Voraussetzung, nicht als Hinreichendes. Vor dem 1. Jänner 2024 `offen`. -/
def beschlussfaehigAlleTir (am : Datum) (anwesend besetzt : Nat) : Wertung :=
  if Datum.lt am geltungsbeginn17 then .offen
  else if anwesend < besetzt then .nein else .offen

/-- Ausgewiesen: Ein Senat, dem ein Mitglied fehlt, ist nicht beschlussfähig. -/
example : beschlussfaehigAlleTir ⟨2026, 7, 1⟩ 2 3 = .nein := by decide

/-- Ausgewiesen: Bei vollständiger Besetzung bleibt es bei `offen`. -/
example : beschlussfaehigAlleTir ⟨2026, 7, 1⟩ 3 3 = .offen := by decide

/-- Ausgewiesen (folgt aus der Definition): Die Anwesenheit aller ist nur eine notwendige Bedingung, `ja` gibt die Funktion nie. -/
theorem beschlussfaehig_nie_ja (am : Datum) (anwesend besetzt : Nat) : beschlussfaehigAlleTir am anwesend besetzt ≠ .ja := by
  unfold beschlussfaehigAlleTir
  split <;> (try split) <;> intro h <;> cases h

/-- Beschlussfassung mit einfacher Mehrheit (§ 17 Abs 5 Satz 3): Mehr Ja-Stimmen als Nein-Stimmen ergibt `ja`, mehr Nein-Stimmen `nein`.
    Gleichstand regelt das Gesetz nicht: `offen`. Vor dem 1. Jänner 2024 `offen`. -/
def beschlussMehrheitTir (am : Datum) (ja nein : Nat) : Wertung :=
  if Datum.lt am geltungsbeginn17 then .offen
  else if nein < ja then .ja
  else if ja < nein then .nein
  else .offen

/-- Ausgewiesen: Drei zu zwei ist beschlossen. -/
example : beschlussMehrheitTir ⟨2026, 7, 1⟩ 3 2 = .ja := by decide

/-- Ausgewiesen: Gleichstand bleibt `offen`. -/
example : beschlussMehrheitTir ⟨2026, 7, 1⟩ 2 2 = .offen := by decide

/-- Umlaufbeschluss im Senat der Leistungsfeststellungskommission (§ 17 Abs 3): Gibt ein Mitglied bis zum Ende der gesetzten Frist keine
    Stimme ab, gilt das als Ablehnung. Ein Umlauf ist nur in dringenden Fällen zulässig (`dringend`, sonst `nein`). Wurde der Antrag nicht allen
    übrigen Mitgliedern zugeleitet (`allenZugeleitet`), ist das Ergebnis `offen` (Lesart). Eine bis zum Fristende abgegebene Stimme (`abgegeben`)
    nimmt die Regel weg (`nein`). Bis zum spätesten möglichen Ende der Frist `frist` (Lesart) `offen`, danach `ja`. Vor dem 1. Jänner 2024
    `offen`. -/
def umlaufLfGiltAlsAblehnung (am frist : Datum) (dringend allenZugeleitet abgegeben : Bool) : Wertung :=
  if Datum.lt am geltungsbeginn17 then .offen
  else if !dringend then .nein
  else if !allenZugeleitet then .offen
  else if abgegeben then .nein
  else if Datum.lt frist geltungsbeginn17 then .offen
  else if (Fristende.endeAvgOderArt5 frist).rechtzeitig am.toTag ≠ .nein then .offen
  else .ja

/-- Ausgewiesen: Am letzten Tag der Frist ohne Stimme gilt noch nichts. -/
example : umlaufLfGiltAlsAblehnung ⟨2026, 7, 10⟩ ⟨2026, 7, 10⟩ true true false = .offen := by decide +kernel

/-- Ausgewiesen: Am Tag danach gilt das Schweigen als Ablehnung. -/
example : umlaufLfGiltAlsAblehnung ⟨2026, 7, 11⟩ ⟨2026, 7, 10⟩ true true false = .ja := by decide +kernel

/-- Ausgewiesen: Ohne Zuleitung an alle gibt das Modell keine Ablehnung aus. -/
example : umlaufLfGiltAlsAblehnung ⟨2026, 7, 11⟩ ⟨2026, 7, 10⟩ true false false = .offen := by decide +kernel

/-- Ausgewiesen: Wer rechtzeitig abgestimmt hat, für den gilt die Regel nicht. -/
example : umlaufLfGiltAlsAblehnung ⟨2026, 7, 11⟩ ⟨2026, 7, 10⟩ true true true = .nein := by decide +kernel

/-- Ausgewiesen: Ohne Dringlichkeit ist der Umlauf nicht zulässig (`nein`). -/
example : umlaufLfGiltAlsAblehnung ⟨2026, 7, 11⟩ ⟨2026, 7, 10⟩ false true false = .nein := by decide +kernel

/-- Entlassung nur einstimmig (§ 17 Abs 5 letzter Satz): Die Gemeinsame Funktion aus `Sperren`, vor dem 1. Jänner 2024 `offen`. -/
def entlassungEinstimmigTir (am : Datum) (nein : Nat) : Wertung :=
  if Datum.lt am geltungsbeginn17 then .offen
  else AustrianLawLean.LehrerDiensthoheit.Sperren.einstimmigEntlassung nein

/-- Ausgewiesen: Eine Gegenstimme schließt die Entlassung aus. -/
example : entlassungEinstimmigTir ⟨2026, 7, 1⟩ 1 = .nein := by decide

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20000562/p14@LTI40041350/t1/satz2: Verbleib im Amt bis zur Neubestellung hängt an einer Tatsache, die das Modell nicht kennt.
@nicht-modelliert 20000562/p15@LTI40036440/abs3: Abberufung wegen dauernder Unfähigkeit oder Pflichtverletzung: Wertung, nicht modelliert.
@nicht-modelliert 20000562/p15@LTI40036440/abs4: Ersatzbestellung für den Rest der Funktionsdauer ist nicht modelliert.
-/

end AustrianLawLean.TirLDHG
