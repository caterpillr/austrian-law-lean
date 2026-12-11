import AustrianLawLean.StVStGermain.Grundsaetze
import AustrianLawLean.StVStGermain.Gleichheit
import AustrianLawLean.StVStGermain.Volksschule
import AustrianLawLean.StVWien.Minderheitenrechte
import AustrianLawLean.VoGrG.Volksgruppen
import AustrianLawLean.VoGrG.Amtssprache
import AustrianLawLean.VoGrG.Topographie
import AustrianLawLean.StGG.Volksstaemme
import AustrianLawLean.EMRK.Diskriminierung

/-!
# Fragen: Minderheitenrechte (Staatsvertrag von St. Germain Art 62 bis 69, StGG Art 19, Staatsvertrag von Wien Art 7, Volksgruppengesetz)

Beispielfragen an die Module von AP 198: `StVStGermain/Grundsaetze.lean`, `StVStGermain/Gleichheit.lean`, `StVStGermain/Volksschule.lean`, `StVWien/Minderheitenrechte.lean`, `VoGrG/Volksgruppen.lean`, `VoGrG/Amtssprache.lean`,
`VoGrG/Topographie.lean` und `StGG/Volksstaemme.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module); sie beginnen mit Ja, Nein oder Offen. **Das Modell sagt nie, dass etwas „zulässig“ oder „zu gewähren“ ist, wenn eine Wertung offen ist**:
Es rechnet, was Wortlaut und gelesene Rechtssätze an Voraussetzungen nennen. Die Listen der Anlagen 1 und 2 des Volksgruppengesetzes, die Schulgesetze (Minderheiten-Schulgesetze), die Rechtsprechung des EGMR und das Unionsrecht sind nicht modelliert.
Die Wertungen in den Beispielen sind Annahmen der Frage.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Minderheitenrechte

/-! ## Sprache vor Gericht -/

/-- **Frage:** Darf ich vor Gericht in meiner Minderheitensprache sprechen?
    **Antwort:** Offen. Es kommt darauf an, welche von **drei voneinander unabhängigen Grundlagen** greift: (1) Art 66 Satz 4 des Staatsvertrags von St. Germain (Verfassungsrang nach Art 149 Abs 1 B-VG): „angemessene Erleichterungen beim Gebrauche ihrer Sprache vor Gericht in Wort oder Schrift“ für nicht
    deutschsprechende österreichische Staatsangehörige (bloße Erleichterungen, nicht eine zusätzliche Amtssprache: VfGH G55/87); (2) Art 7 Z 3 Satz 1 des Staatsvertrags von Wien: Die slowenische oder kroatische Sprache ist in Verwaltungs- und Gerichtsbezirken Kärntens, des Burgenlandes und der Steiermark mit
    slowenischer, kroatischer oder gemischter Bevölkerung zusätzlich zum Deutschen als Amtssprache zugelassen; **jedermann** kann sich darauf berufen, ohne Nachweis der Zugehörigkeit zu einer Minderheit (G55/87); (3) § 13 des Volksgruppengesetzes: Bei den Behörden und Gerichten der Anlage 2 kann die kroatische, slowenische oder ungarische Sprache zusätzlich zur
    deutschen verwendet werden (Abs 1 und 2 „jedermann“). Ist keine der Grundlagen `ja`, sagt das Modell nicht „verboten“, sondern höchstens „keine der drei Grundlagen trägt“ (`nein` heißt hier nur das). Ist die Voraussetzung einer Grundlage offen (Bezirk, Anlage 2),
    ist das Ergebnis `offen`. Weitere Pflichten bei Verhandlungen: Dolmetscher, wenn das Organ der Sprache nicht mächtig ist (§ 15 Abs 3; VfGH B1085/07). Eine Pflicht zu zweisprachigen Organwaltern folgt nicht daraus (B1085/07).
    Grenzen: Wer Kroatisch spricht, im Burgenland und bei einem Gericht der Anlage 2: alle drei `ja`. Wer Tschechisch spricht und nicht deutschsprechend ist, hat nur Art 66 Satz 4. Wer deutschsprechend ist und eine nicht genannte Sprache wählt, hat keine der drei Grundlagen. -/
theorem frage_gericht :
    (VoGrG.Amtssprache.gerichtssprache true .nein .kroatisch .burgenland .ja .ja .nein).mindestensEineGrundlage = .ja ∧
    VoGrG.Amtssprache.gerichtssprache true .nein .tschechisch .anderes .nein .nein .nein =
      { stGermain := .ja, stvWien := .nein, voGrG := .nein } ∧
    (VoGrG.Amtssprache.gerichtssprache true .ja .tschechisch .anderes .nein .nein .nein).mindestensEineGrundlage = .nein ∧
    (VoGrG.Amtssprache.gerichtssprache true .offen .kroatisch .kaernten .offen .offen .offen).mindestensEineGrundlage = .offen ∧
    VoGrG.Amtssprache.dolmetscherBeizuziehen false = true := by
  decide

/-! ## Zweisprachige Ortstafeln -/

/-- **Frage:** Muss die Gemeinde zweisprachige Ortstafeln aufstellen?
    **Antwort:** Ja, wenn die Ortstafel im Bereich der in Anlage 1 des Volksgruppengesetzes bezeichneten Gebietsteile steht: Nach § 12 Abs 1 (Verfassungsbestimmung) sind Bezeichnungen und Aufschriften topographischer Natur, die von Gebietskörperschaften (oder anderen Körperschaften und Anstalten des öffentlichen Rechts)
    angebracht werden, „in deutscher Sprache und in der Sprache der in Betracht kommenden Volksgruppen zu verfassen“; das gilt auch für die Hinweiszeichen „Ortstafel“ und „Ortsende“ (§ 12 Abs 2). **Sonst Offen:** Nach Art 7 Z 3 Satz 2 des Staatsvertrags von Wien gilt dasselbe in „Bezirken“ mit slowenischer, kroatischer
    oder gemischter Bevölkerung; der VfGH sieht darin die **Ortschaft** und hält eine Ortschaft mit mehr als 10 % Minderheitenanteil über einen längeren Zeitraum für erfasst (G213/01; V124/10 stellt „jedenfalls mehr als 10%“ für die geprüften Ortschaften fest, 25. 2. 2011; **vor** der Novelle BGBl. I Nr. 46/2011; zum Verhältnis nach der Novelle ist keine Entscheidung gelesen).
    Unter 10 Prozent folgt daraus nie „nein“: die Marke ist als hinreichend gelesen; dass sie nicht notwendig ist, ist ein Schluss des Modells, kein Rechtssatz. Das Modell hat keinen Ausgang „nein“. Ob ein Ort in der Anlage 1 liegt, ist eine Wertung (die Anlage wird nicht nachgebildet).
    Grenzen: Anlage 1 `ja`; außerhalb der Anlage 1 und weniger als 10 Prozent: `offen`; ein privater Anbringer ist nicht erfasst. -/
theorem frage_ortstafel :
    VoGrG.Topographie.gemeindeMussZweisprachig .gebietskoerperschaft .ja .slowenisch .kaernten .nein = .ja ∧
    VoGrG.Topographie.gemeindeMussZweisprachig .gebietskoerperschaft .nein .slowenisch .kaernten .ja = .ja ∧
    VoGrG.Topographie.gemeindeMussZweisprachig .gebietskoerperschaft .nein .slowenisch .kaernten .nein = .offen ∧
    VoGrG.Topographie.gemeindeMussZweisprachig .gebietskoerperschaft .offen .kroatisch .burgenland .offen = .offen ∧
    VoGrG.Topographie.gemeindeMussZweisprachig .privat .ja .slowenisch .kaernten .ja = .offen ∧
    StVWien.Minderheitenrechte.mehrAlsZehnProzent 101 = true ∧ StVWien.Minderheitenrechte.mehrAlsZehnProzent 100 = false := by
  decide

/-! ## Gilt der Vertrag von 1919 heute noch? -/

/-- **Frage:** Gilt der Staatsvertrag von St. Germain von 1919 heute noch?
    **Antwort:** Offen. Art 149 Abs 1 B-VG sagt wörtlich: „Neben diesem Gesetz haben im Sinne des Art. 44 Abs. 1 unter Berücksichtigung der durch dieses Gesetz bedingten Änderungen als Verfassungsgesetze zu gelten: […] Abschnitt V des III. Teiles des Staatsvertrages von Saint-Germain
    vom 10. September 1919, StGBl. Nr. 303 aus 1920.“ (`NOR40197306`). Abschnitt V sind die Artikel 62 bis 69; die anderen Teile des Vertrags nennt Art 149 Abs 1 nicht (daraus folgt kein Umkehrschluss: das Modell sagt `offen`, nicht „nein“).
    Der VfGH wendet Art 62, 63, 65, 66, 67 und 68 als geltende Verfassungsbestimmungen an (gelesen: für Art 63 und 66 zuletzt B13/88, 12. 12. 1988, „im Verfassungsrang stehenden“ Art 63 und 66; für Art 67 und 68 bis WI-9/79, 1981; für Art 62 nur 1925 und 1926; für Art 65 B112/47 und B164/48, zuletzt 1949, mit einer Einschränkung des Anwendungsbereichs); für Art 64 und 69 ist **kein** Rechtssatz gelesen (0 Treffer beim VfGH und VwGH), deshalb leitet das Modell aus ihnen keine Rechtsfolge her. Die Belege sind eine Lesart („wendet an“ heißt „hält für geltend“), kein jüngerer Beleg als 1988 für Art 63 und 66 ist gelesen.
    **Art 69** (Garantie des Völkerbundes): Das RIS vermerkt „Art. 69 ist infolge Auflösung des Völkerbundes unanwendbar.“ Eine Entscheidung dazu ist nicht gelesen: das Modell sagt `offen` und zeigt die Anmerkung daneben.
    Grenzen: Art 62 bis 69 `ja` (Rang); Art 61 und Art 70 `offen` (nicht genannt, kein „nein“). -/
theorem frage_vertrag_1919 :
    (∀ a : StVStGermain.Grundsaetze.Artikel, a.rang = .ja) ∧
    StVStGermain.Grundsaetze.rangNachArt149 61 = .offen ∧ StVStGermain.Grundsaetze.rangNachArt149 70 = .offen ∧
    StVStGermain.Grundsaetze.Artikel.art66.rechtsfolgeHerleitbar = .ja ∧
    StVStGermain.Grundsaetze.Artikel.art64.rechtsfolgeHerleitbar = .offen ∧
    StVStGermain.Grundsaetze.Artikel.art69.rechtsfolgeHerleitbar = .offen ∧
    StVStGermain.Grundsaetze.Artikel.art69.risAnmerkung = some "Art. 69 ist infolge Auflösung des Völkerbundes unanwendbar." := by
  refine ⟨StVStGermain.Grundsaetze.rang_alle_ja, ?_⟩
  decide

/-! ## Gleichheit ohne Unterschied der Sprache -/

/-- **Frage:** Darf mich der Staat wegen meiner Sprache schlechter behandeln als andere?
    **Antwort:** Offen. Art 66 Satz 1 des Staatsvertrags von St. Germain („Alle österreichischen Staatsangehörigen ohne Unterschied der Rasse, der Sprache oder Religion sind vor dem Gesetze gleich“, Verfassungsrang) schützt **nur Staatsangehörige** (VfGH B65/74) und wird nach der Schablone von Art 2 StGG geprüft
    (B111/48, B39/48): Ungleichbehandlung und sachliche Rechtfertigung sind Wertungen. Eine Behandlung, die an die Sprache anknüpft und nicht sachlich gerechtfertigt ist, ist `unsachlich`; ist die Rechtfertigung offen, bleibt es `offen`. Der **Maßstab** der Rechtfertigung ist für Art 66 nicht gelesen
    (für Art 7 Abs 1 Satz 2 B-VG und Art 14 EMRK verlangt der VfGH „besonders schwerwiegende Gründe“, G230/2021; das Modell überträgt das nicht). Nicht-Staatsangehörige: Art 66 ist `nichtBetroffen` (das heißt nicht „zulässig“); dann kommt Art 14 EMRK in Betracht, aber nur zusammen mit einem Konventionsrecht
    (siehe `EMRK.Diskriminierung`). Eine andere Anknüpfung als Rasse, Sprache oder Religion (etwa das Geschlecht) fällt nicht unter Art 66 Satz 1, sondern unter andere Gleichheitsnormen.
    Grenzen: Staatsangehöriger, Sprache, nicht sachlich: `unsachlich`; sachlich: `sachlichGerechtfertigt`; Rechtfertigung offen: `offen`; Fremder: `nichtBetroffen`; Geschlecht: `merkmalNichtGenannt`. -/
theorem frage_gleichheit_sprache :
    StVStGermain.Gleichheit.pruefeSatz1 true .sprache .ja .nein = .gleichheit .unsachlich ∧
    StVStGermain.Gleichheit.pruefeSatz1 true .sprache .ja .ja = .gleichheit .sachlichGerechtfertigt ∧
    StVStGermain.Gleichheit.pruefeSatz1 true .sprache .ja .offen = .gleichheit .offen ∧
    StVStGermain.Gleichheit.pruefeSatz1 false .sprache .ja .nein = .gleichheit .nichtBetroffen ∧
    StVStGermain.Gleichheit.pruefeSatz1 true .geschlecht .ja .nein = .merkmalNichtGenannt ∧
    EMRK.Diskriminierung.pruefe
      { konventionsrecht := .ja, anknuepfung := .genannt .sprache, differenziert := true, vergleichbar := .ja, rechtfertigung := .nein } = .verboten ∧
    EMRK.Diskriminierung.pruefe
      { konventionsrecht := .nein, anknuepfung := .genannt .sprache, differenziert := true, vergleichbar := .ja, rechtfertigung := .nein } =
        .nichtBetroffen .keinKonventionsrecht := by
  decide

/-! ## Volksschulunterricht in der Minderheitensprache -/

/-- **Frage:** Habe ich Anspruch auf Volksschulunterricht für mein Kind in der Minderheitensprache?
    **Antwort:** Offen. Zwei Grundlagen: Art 68 des Staatsvertrags von St. Germain verlangt in den Städten und Bezirken, „wo eine verhältnismäßig beträchtliche Zahl anderssprachiger als deutscher österreichischer Staatsangehöriger wohnt“, „angemessene Erleichterungen“, um den Unterricht in der eigenen Sprache sicherzustellen
    (der Wortlaut garantiert nicht einen bestimmten Unterricht); die Schwelle „verhältnismäßig beträchtliche Zahl“ ist eine **Wertung**, eine Zahl dazu ist nicht gelesen (die 10-Prozent-Marke der Rechtsprechung zu Art 7 Z 3 StV Wien gilt für andere Wortlaute). Deutsch darf Pflichtgegenstand sein (Art 68 Satz 2; Wortlaut, nicht modelliert).
    Art 7 Z 2 des Staatsvertrags von Wien: „Anspruch auf Elementarunterricht in slowenischer oder kroatischer Sprache“ für Staatsangehörige der slowenischen und kroatischen Minderheit in Kärnten, Burgenland und Steiermark; im autochthonen Siedlungsgebiet besteht er (VfGH G233/89, B1230/01), außerhalb hängt die Einrichtung vom tatsächlichen Bedarf ab (G233/89).
    Bloßer Fremdsprachenunterricht in der Minderheitensprache ist kein Elementarunterricht (G2/00), eine Beschränkung auf die ersten drei Schulstufen ist unzulässig (G2/00). Für andere Gruppen (Ungarisch, Tschechisch, Slowakisch, Romanes) hat das Modell nur Art 68 St. Germain; weitere Normen (Schulrecht) sind nicht modelliert.
    Grenzen: Schwelle `ja`: Erleichterungen zu gewähren; Schwelle `nein`: Art 68 greift nicht; Schwelle `offen`: `offen`; Slowenisch in Kärnten im autochthonen Gebiet: Anspruch festgestellt. -/
theorem frage_volksschule :
    StVStGermain.Volksschule.pruefeUnterricht true true .ja = .erleichterungenZuGewaehren ∧
    StVStGermain.Volksschule.pruefeUnterricht true true .nein = .schwelleNichtErreicht ∧
    StVStGermain.Volksschule.pruefeUnterricht true true .offen = .offen ∧
    StVWien.Minderheitenrechte.pruefeElementarunterricht true .slowenisch .kaernten .ja .nein = .anspruchFestgestellt ∧
    StVWien.Minderheitenrechte.pruefeElementarunterricht true .kroatisch .burgenland .offen .offen = .offen ∧
    StVWien.Minderheitenrechte.genuegtElementarunterricht true false = .nein := by
  decide

end AustrianLawLean.Fragen.Minderheitenrechte
