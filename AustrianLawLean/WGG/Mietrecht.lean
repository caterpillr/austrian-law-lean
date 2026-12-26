import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MRG.Mietvertrag
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Anwendung mietrechtlicher Bestimmungen auf Genossenschaftswohnungen (§ 20 WGG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. WGG (Gesetzesnummer `10011509`): § 20
(`NOR40244831`). Eine künftige Fassung ist im RIS nicht verzeichnet (abgefragt mit `--datum 2028-06-01`).
Anschluss: `MRG.Mietvertrag` (Mindestbefristung nach § 29 Abs 1 Z 3 lit b MRG).

Zitate:
* **§ 20 Abs 1 Z 1 lit a WGG (Eingang):** „Wenn die Miet- oder sonstigen Nutzungsgegenstände der
  Baulichkeit im Eigentum (Baurecht) einer Bauvereinigung stehen, a) gelten die §§ 3 bis 6, § 10, § 13
  Abs. 3 zweiter Satz, die §§ 15a bis 16a, 17 bis 18b, § 18c Abs. 1, 3 und 4, §§ 19 und 20, § 21 Abs. 1 Z 7
  und Abs. 6, § 22 sowie die Verteilungsgrundsätze des § 24 Abs. 1 und die §§ 43, 45 und 47 des
  Mietrechtsgesetzes nicht; […]“
* **§ 20 Abs 1 Z 1 lit b WGG (Eingang):** „b) sind § 2 und die §§ 7 bis 9 sowie die §§ 11 bis 14,
  ausgenommen § 13 Abs. 3 zweiter Satz, § 15 mit der Maßgabe, dass als Hauptmietzins im Sinne dessen
  Absatz 1 Z 1 das nach § 14 Abs. 1 Z 1 bis 5 und 8 dieses Bundesgesetzes jeweils zulässige Entgelt
  gilt. […]“
* **§ 20 Abs 1 Z 1 lit c WGG (Eingang):** „c) sind abweichend von lit. b die §§ 12 bis 14 MRG nicht
  anzuwenden und darf die Mindestbefristungsdauer von drei Jahren für Wohnungen gemäß § 29 Abs. 1 Z 3 lit.
  b MRG nur unterschritten werden, wenn ein Miet- oder sonstiger Nutzungsvertrag aa) über einen
  Mietgegenstand, der im Rahmen eines Beherberungsbetriebes ohne touristische Nutzung mit einer
  Mindestbefristungsdauer von zwei Monaten oder des Betriebes eines hierfür besonders eingerichteten
  Heimes für ledige oder betagte Menschen, Lehrlinge, jugendliche Arbeitnehmer, Schüler oder Studenten
  oder bb) über Wohnungen oder Wohnräume gemäß § 1 Abs. 2 Z 1a MRG oder cc) über eine Wohnung oder
  Wohnräume mit einer sozialen Einrichtung, die die Betreuung betreuungsbedürftiger Menschen wahrnimmt
  oder direkt mit einer Betreuungsperson (einer Pflegekraft), oder einer Person, die in naher Umgebung
  einen nahen Angehörigen pflegt oder dd) über Mietgegenstände in Baulichkeiten, die gemäß § 2 Z 1 in
  absehbarer Zeit, spätestens aber innerhalb von 18 Monaten in größerem Umfang saniert werden oder ee) in
  einem Studentenheim, […] abgeschlossen wird.“
* **§ 20 Abs 1 Z 2 WGG:** „Wenn ein Miet- oder sonstiger Nutzungsgegenstand der Baulichkeit im
  Wohnungseigentum der Bauvereinigung steht, gelten die Bestimmungen dieses Bundesgesetzes sowie die in Z
  1 lit. a und b genannten Bestimmungen des Mietrechtsgesetzes.“
* **§ 20 Abs 1 Z 2a WGG (Eingang):** „Wenn (Wohnungs-)Eigentum aus Anlass der Errichtung gemäß den §§ 15
  und 15a eingeräumt oder an einem Miet- oder sonstigen Nutzungsgegenstand der Baulichkeit zugunsten des
  bisherigen Mieters gemäß den §§ 15b bis 15i (Wohnungs-)Eigentum begründet (oder bereits begründetes
  Eigentum veräußert) worden ist, gelten die Bestimmungen dieses Bundesgesetzes mit Ausnahme dessen § 15h
  nicht und jene des Mietrechtsgesetzes nach Maßgabe dessen § 1 Abs. 1, 2 und 4, sofern § 15h nichts
  anderes bestimmt.“
* **§ 20 Abs 1 Z 2b WGG:** „Wenn an einem Miet- oder sonstigen Nutzungsgegenstand der Baulichkeit sonst
  nachträglich Wohnungseigentum begründet worden ist, gelten die in Z 3 genannten Bestimmungen dieses
  Bundesgesetzes.“
* **§ 20 Abs 1 Z 3 WGG (Eingang):** „Wenn nach der Errichtung der Baulichkeit a) das Eigentum (Baurecht)
  an einen Erwerber übergeht, der keine gemeinnützige Bauvereinigung ist oder b) die Bauvereinigung die
  Gemeinnützigkeit verliert, sind die Bestimmungen der § 8 Abs. 3 letzter Satz, §§ 13 bis 15f, §§ 15h bis
  20 Abs. 1 Z 1 lit. b, §§ 20 Abs. 1 Z 2 bis 22 und § 39 Abs. 8 bis 13, 18, 19, 21 und 24 bis 27 dieses
  Bundesgesetzes weiterhin sinngemäß anzuwenden.“
* **§ 20 Abs 4 WGG:** „Eine Bauvereinigung in der Rechtsform einer Genossenschaft kann im Fall des § 12
  oder § 14 des Mietrechtsgesetzes verlangen, dass die in den Nutzungsvertrag eintretende(n) Person(en)
  der Genossenschaft als Mitglied beitritt/beitreten.“
* **§ 20 Abs 5 WGG (Eingang, Z 1 und Z 4):** „Der Mieter oder sonstige Nutzungsberechtigte einer Wohnung,
  der in den letzten zwanzig Jahren vor Beendigung des Miet- oder sonstigen Nutzungsverhältnisses in der
  zum Gebrauch überlassenen Wohnung Aufwendungen zur wesentlichen Verbesserung (§ 9 des
  Mietrechtsgesetzes) gemacht hat, die über seine Miet- oder sonstige Nutzungsdauer hinaus wirksam und von
  Nutzen sind, hat bei Beendigung des Miet- oder sonstigen Nutzungsverhältnisses Anspruch auf Ersatz der
  Aufwendungen nach Maßgabe der folgenden Voraussetzungen: 1. Der Anspruch auf Ersatz dieser Aufwendungen
  vermindert sich um eine jährliche Abschreibung. Das Ausmaß dieser Abschreibung beträgt für jedes
  vollendete Jahr: a) bei den in Z 2 lit. a und b genannten Aufwendungen ein Zehntel, b) bei den von
  einer Gebietskörperschaft aus öffentlichen Mitteln geförderten Aufwendungen einen Bruchteil, der sich
  aus der Laufzeit der Förderung errechnet, c) sonst ein Zwanzigstel.“ Z 4: „Der Anspruch auf Ersatz ist
  bei sonstigem Verlust des Anspruches der Bauvereinigung vom Mieter oder sonstigen Nutzungsberechtigten
  unter Vorlage von Rechnungen schriftlich anzuzeigen: a. bei einvernehmlicher Auflösung des Miet- oder
  sonstigen Nutzungsverhältnisses spätestens 14 Tage nach Abschluss der Auflösungsvereinbarung, b. bei
  Aufkündigung des Miet- oder sonstigen Nutzungsverhältnisses durch den Mieter oder sonstigen
  Nutzungsberechtigten spätestens 14 Tage nach Zustellung der Aufkündigung an die Bauvereinigung, c) in
  allen übrigen Fällen binnen einer Frist von zwei Monaten ab Eintritt der Rechtskraft des Räumungstitels,
  bei früherer Zurückstellung des Miet- oder Nutzungsgegenstandes jedoch spätestens mit der
  Zurückstellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026: ‚WGG §20‘ (RIS Justiz, 38 Treffer, erste 10 gelesen); VwGH und VfGH nicht abgefragt. Früher
außerdem in der Abfrage zu § 17:
* **OGH RS0132757** (`ECLI:AT:OGH0002:2019:RS0132757`): bei Veräußerung vor dem 1. März 1991 gilt weiter das MRG, nicht das WGG
  (Annahme zu `Lage.eigentumsuebergang`).
* **OGH RS0105000** (`ECLI:AT:OGH0002:1994:RS0105000`): seit 1. März 1991 kommt es auf die Errichtung durch eine gemeinnützige
  Bauvereinigung im eigenen Namen an (`abs1Anwendbar`).
* **OGH RS0133811** (`ECLI:AT:OGH0002:2021:RS0133811`): wendet im Fall des § 14 Abs 2 MRG § 46 Abs 2 MRG mit § 13 Abs 6 WGG an
  (spricht dafür, lit c nur auf die Ausnahmen zu beziehen; nicht als Entscheidung dieser Frage gewertet). Das Modell liest lit c so
  (`mrgGeltung`: außerhalb der Ausnahmen gelten die §§ 12 bis 14 MRG), mit den dort genannten Gründen und der Gegenlesart.
* **OGH RS0111649** (`ECLI:AT:OGH0002:1999:RS0111649`): Abs 1 klärt, welche Normen des WGG welche des MRG verdrängen.
* **OGH RS0111651** (`ECLI:AT:OGH0002:1999:RS0111651`), zu früherer Fassung der Z 2 (vor Z 2a): bei Wohnungseigentum blieben
  bestehende Mietverhältnisse den §§ 14 bis 22 WGG unterworfen; die geltende Z 2a sagt das Gegenteil für ihre Fälle.
* **OGH RS0134288** (`ECLI:AT:OGH0002:2023:RS0134288`): kein Abrechnungsanspruch nach § 19a gegen den Verwalter, wenn die
  Bauvereinigung nicht mehr Wohnungseigentümerin ist (Verweis in Z 2b, nicht gerechnet).
* **OGH RS0132142** (`ECLI:AT:OGH0002:2018:RS0132142`): § 24 Abs 1 MRG (Verteilungsgrundsätze) gilt nicht.
* **OGH RS0070334** (`ECLI:AT:OGH0002:1994:RS0070334`): dreijährige Verjährung der Rückforderung (§ 27 Abs 3 MRG), nicht
  Gegenstand dieses Moduls.
* **OGH RS0131042** (`ECLI:AT:OGH0002:2016:RS0131042`): Berücksichtigung von Investitionen beim Fixpreis nach Abs 5 (§ 18 Abs 3b,
  `WGG.WohnungseigentumPreis`).
* **OGH RS0118768** (`ECLI:AT:OGH0002:2004:RS0118768`): »Zufolge der Verweisung des § 20 WGG gilt die
  Exekutionsbeschränkung des § 42 Abs 4 MRG - mit der Rechtsfolge einer Einstellung nach § 39 Abs 1 Z 2
  EO - auch hier« (Exekution auf Bestandrechte; nicht modelliert).
Zur Mindestbefristung (lit c) wurde keine Rechtsprechung gefunden.

## Befunde

* **Welches Regime gilt, hängt an der Eigentumslage (`lage`, `entgeltregeln_ausser_2a`):** Die
  Entgeltregeln der §§ 13 bis 14d WGG gelten in den Fällen Z 1, Z 2, Z 2b und Z 3 (Z 3 sinngemäß),
  nicht aber in Z 2a nach Übertragung ins Eigentum zugunsten des Mieters (dort das MRG nach seinem § 1).
* **Kein Richtwertmietzins im Eigentum der Bauvereinigung (`richtwert_nicht_bei_z1`):** In Z 1 gelten
  die §§ 15a bis 16a MRG nicht; als Hauptmietzins gilt das Entgelt nach § 14 Abs 1 Z 1 bis 5 und 8 WGG.
  Für Z 2, Z 2a, Z 2b und Z 3 entscheidet das Modell nicht (`none`), weil die Verweise auf Z 1 lit a und b
  oder auf § 1 MRG mehrdeutig oder nur sinngemäß sind.
* **Mindestbefristung: der Wortlaut des WGG (drei Jahre) und der des MRG für Unternehmer (fünf Jahre)
  fallen auseinander (`wgg_gleich_mrg_privat`, `mrg_unternehmer_laenger`, `befristung_strittig`):**
  § 20 Abs 1 Z 1 lit c spricht von „drei Jahren“ für Wohnungen nach § 29 Abs 1 Z 3 lit b MRG; das MRG
  verlangt seit 1. Jänner 2026 für Unternehmer als Vermieter fünf Jahre
  (`MRG.Mietvertrag.mindestbefristungMonate`). Eine gemeinnützige Bauvereinigung ist als auf Dauer
  angelegte Organisation selbständiger wirtschaftlicher Tätigkeit (§ 1 Abs 2 KSchG) voraussichtlich
  Unternehmer. § 20 Abs 1 Z 1 lit b WGG ordnet zudem an, dass §§ 25 bis 42a MRG (also auch § 29) gelten.
  Ob die „drei Jahre“ in lit c ein überholter Verweis oder eine eigene, strengere oder mildere Regel sind,
  ist offen. Das Modell entscheidet deshalb nicht: Unter drei Jahren ist die Befristung ohne Ausnahme
  unzulässig, ab fünf Jahren zulässig, dazwischen ist das Ergebnis `none` (`befristungZulaessig`).
  `MRG.Anwendungsbereich` sagt für gemeinnützige Bauvereinigungen ebenfalls `none` (§ 1 Abs 3 MRG).
  Die Materialien helfen nicht weiter: Der Ausschussbericht 337 BlgNR XXVIII. GP zum 5. MILG
  (https://www.parlament.gv.at/dokument/XXVIII/I/337/fnameorig_1727714.html) spricht nur vom ‚Anwendungsbereich des
  Mietrechtsgesetzes (MRG)‘ und nennt weder § 20 WGG noch gemeinnützige Bauvereinigungen; BGBl. I Nr. 114/2025
  änderte § 20 WGG nicht. § 49k Abs 4 MRG (`NOR40273697`) gilt für Mietverträge, die „nach dem 31. Dezember 2025 geschlossen oder
  vertraglich oder gesetzlich erneuert werden“. Die Abfrage `ris.py judikatur "WGG §20"` (Justiz, 38 Treffer, die
  ersten zehn gesehen) ergab keine Entscheidung zur lit c.
  Auch die Erläuterungen der Regierungsvorlage 269 BlgNR XXVIII. GP (S 8 f, „Zu Z 3 bis 5 (§ 29 MRG)“,
  https://www.parlament.gv.at/dokument/XXVIII/I/269/fname_1718389.pdf) nennen weder § 20 WGG noch gemeinnützige
  Bauvereinigungen; die Ausnahme bei drei Jahren knüpfe an Vermieter, die ‚nicht Unternehmer im Sinn des
  Konsumentenschutzgesetzes sind‘, und ‚Juristische Personen des öffentlichen Rechts gelten immer als
  Unternehmer.‘ Sie erklären den Unternehmerbegriff (Unternehmen ist ‚jede auf Dauer angelegte Organisation selbständiger
  wirtschaftlicher Tätigkeit, mag sie auch nicht auf Gewinn gerichtet sein‘; Rechtsprechung zum ‚Vermieter als
  Unternehmer‘, RS0065317, soll herangezogen werden), sagen aber zu den Bauvereinigungen nichts; die Frage bleibt
  offen.
  Abgefragt (Issue #62, Stand 9. 12. 2026): ris.py "WGG" § 20 mit Stichtag 1. 6. 2025 (lit c lautet
  vor und nach dem 1. Jänner 2026 gleich, „drei Jahren“); ris.py "MRG" § 49k (Abs 4: § 29 MRG nF gilt für
  Verträge, die nach dem 31. Dezember 2025 geschlossen oder erneuert werden; eine Übergangsbestimmung im WGG
  dazu gibt es nicht); Justiz (OGD) Norm "WGG §20" (38 Treffer, kein Rechtssatz und keine Entscheidung zur
  lit c), Norm "MRG §29" ab 1. 6. 2025 (nur allgemeine Rechtssätze, keine Entscheidung zum WGG) und
  Volltext „Bauvereinigung“ ab 1. 1. 2026 (drei Rechtssätze zu § 22 WGG bzw. MRG § 15, nichts zur
  Befristung). Entscheidung nach 1. 1. 2026 zur Mindestdauer: keine gefunden. Verwandt, aber nicht
  entscheidend: § 8 Abs 3 WGG (NOR40216869): „Bei der,
  vorbehaltlich wohnbauförderungsrechtlicher Vorschriften der Länder, grundsätzlich unbefristeten Vergabe
  von Wohnungen hat sich die Bauvereinigung von objektiven Gesichtspunkten […] leiten zu lassen“ (Vergabe,
  Gebarungsrecht, keine Mindestdauer). Die parlamentarische Anfrage 6096/J XXVIII. GP fragt nach einer
  ‚wohnzivilrechtliche[n] Verankerung des weitestgehenden Befristungsverbots gemäß § 8 WGG‘ und nennt
  dessen Charakter ‚rein gebarungsrechtlich[]‘; die Anfragebeantwortung 5481/AB vom 20. 7. 2026 sagt nur,
  das Ressort werde ‚dieses Anliegen im Zuge von zukünftigen Gesetzesvorhaben prüfen‘. Zur Frage drei
  oder fünf Jahre sagen beide nichts. Beispiel: ein Vertrag auf
  vier Jahre (48 Monate) ohne Ausnahme ist nach dem Wortlaut des WGG zulässig (ab drei Jahren), nach § 29
  Abs 1 Z 3 lit b MRG für einen Unternehmer als Vermieter nicht (unter fünf Jahren); das Modell sagt
  `none` (`vier_jahre_offen`).
* **Ausnahmen drücken die Frist nur ab (`ausnahme_nie_mehr`):** Die Ausnahmen aa) bis ee) erlauben eine
  kürzere Befristung, nie eine längere Mindestdauer; bei aa) gilt eine Mindestdauer von zwei Monaten.
* **Ersatz für Verbesserungen sinkt (abgerundet linear) auf null (`ersatz_le`, `ersatz_mono`):** Bei der
  Zehntel-Abschreibung (Z 1 lit a) ist nach zehn vollendeten Jahren nichts mehr zu ersetzen
  (`ersatz_nach_laufzeit`); bei Aufwendungen vor mehr als zwanzig Jahren besteht kein Anspruch.

**Annahmen:** (0) Die Ausnahmen bb) bis ee) der lit c lassen nach dem Wortlaut die Unterschreitung der
Mindestbefristung zu; das Modell nimmt an, dass damit auch die Mindestdauer des § 29 MRG für diese Verträge
entfällt (sonst blieben die Ausnahmen leer). (1) Die Lage nach § 20 Abs 1 ist ein Parameter (`Lage`); ob mehrere Ziffern zugleich
zutreffen, ist nicht modelliert. (2) Cent, Abschreibung abgerundet; ein Jahr ist mit dem Jahrestag
vollendet (§ 902 Abs 2 ABGB), die zwanzig Jahre zählen als Zeitraum auf den Tag, ein freier Tag verschiebt nichts. (3) Die Laufzeit der
Förderung (Z 1 lit b) ist Parameter in ganzen Jahren, mindestens 1. (4) `ersatz` rechnet Beendigungen nach dem 28. Februar 2011;
frühere nicht (Art 5 Abs 3 Z 1 lit c BGBl. Nr. 68/1991: `WGG.UebergangNovellen`). Die Regeln zu Anzeige und Verbesserung (Z 4, 4a) gelten bei
Auflösung nach dem 30. September 2006 (§ 39 Abs 29).

## Mutationstest

`tools/mutiere.py -j 1`, 22. Dezember 2026, nur die nach dem Review geänderten Definitionen (`ersatzVoraussetzungen`, `mrgGeltung`, `mrgNachLitAB`): 13 gültig, 12 getötet, 1 überlebt (gleichwertig: vertauschte Argumente von `Wertung.und`).

Nach der Behebung der Review-Befunde (22. Dezember 2026, `tools/mutiere.py -j 1`, nur die geänderten Definitionen): 9 gültig, 9 getötet.

## Nicht modelliert

* Abs 2, 4 und 6: `WGG.Kuendigungsgruende`; Abs 3 und 3a dort. § 20a WGG, die Wirkung von lit c auf die Eintrittsrechte
  (`MRG.Eintritt`), der Vertrag selbst (`MRG.Mietvertrag`).

@nicht-modelliert p20/abs1/z4: Sinngemäße Anwendung des Artikel IV des 2. Wohnrechtsänderungsgesetzes (anderes Gesetz).
@nicht-modelliert p20/abs5/z5: Einordnung als Maßnahme nach § 14a Abs 2 Z 2 MRG und Abrechnung nach § 19 Abs 1 (Verweis).
@nicht-modelliert p20/abs5/z7: Ansprüche nach §§ 1097, 1036, 1037 ABGB bleiben unberührt (keine eigene Regel).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 Abs 1, 5 WGG (Anwendung des MRG, Ersatz), OGH RS0118768, RS0132757, RS0105000 | `entgeltregeln_ausser_2a`, `mrg_unternehmer_laenger`, `ersatz_mono`, `ausnahme_nie_mehr`, `mrg_geltung_beispiele`, `abs5_beispiele`

namespace AustrianLawLean.WGG.Mietrecht

open AustrianLawLean.Grundlagen (Datum)

/-- Die Lage des Miet- oder Nutzungsgegenstands nach § 20 Abs 1. -/
inductive Lage where
  /-- Z 1: im Eigentum (Baurecht) der Bauvereinigung. -/
  | eigentumBauvereinigung
  /-- Z 2: im Wohnungseigentum der Bauvereinigung. -/
  | wohnungseigentumBauvereinigung
  /-- Z 2a: Wohnungseigentum aus Anlass der Errichtung oder zugunsten des bisherigen Mieters
      begründet (§§ 15 bis 15i). -/
  | eigentumZugunstenMieter
  /-- Z 2b: sonst nachträglich Wohnungseigentum begründet. -/
  | sonstNachtraeglichWE
  /-- Z 3: Eigentum an Nicht-Bauvereinigung übergegangen oder Gemeinnützigkeit verloren. -/
  | eigentumsuebergang
  deriving DecidableEq, Repr

/-- Gelten die Entgeltregeln der §§ 13 bis 14d WGG? Z 1 und Z 2: das Gesetz gilt; Z 2b: die in Z 3
    genannten Bestimmungen (§§ 13 bis 15f); Z 3: weiterhin sinngemäß; Z 2a: die Bestimmungen des WGG
    gelten „mit Ausnahme dessen § 15h nicht“. Annahmen: Z 2a idF BGBl. I Nr. 88/2022 für Entscheidungen nach deren Kundmachung
    (Art 4 Abs 1v, § 8 ABGB); bei `eigentumsuebergang` ein Übergang nach dem 28. Februar 1991 (RS0132757).

    @key p20/abs1/z2 p20/abs1/z2a p20/abs1/z2b p20/abs1/z3/satz1 p20/abs1/z3/lita p20/abs1/z3/litb p20/abs1/z3/s1 -/
def entgeltregelnGelten : Lage → Bool
  | .eigentumBauvereinigung => true
  | .wohnungseigentumBauvereinigung => true
  | .eigentumZugunstenMieter => false
  | .sonstNachtraeglichWE => true
  | .eigentumsuebergang => true

/-- Mindestbefristungsdauer nach § 20 Abs 1 Z 1 lit c in Monaten: „drei Jahre“ (Wortlaut des WGG). -/
def mindestbefristungMonate : Nat := 36

/-- Mindestbefristungsdauer nach § 29 Abs 1 Z 3 lit b MRG für einen Unternehmer als Vermieter in Monaten
    (fünf Jahre, seit 1. Jänner 2026); eine gemeinnützige Bauvereinigung ist voraussichtlich Unternehmer. -/
def mindestbefristungMrgUnternehmerMonate : Nat := MRG.Mietvertrag.mindestbefristungMonate true

/-- Die Ausnahmen aa) bis ee) der lit c. -/
inductive Ausnahme where
  /-- aa) Beherbergungsbetrieb ohne touristische Nutzung (Mindestdauer zwei Monate) oder besonders
      eingerichtetes Heim. -/
  | beherbergungOderHeim
  /-- bb) Wohnungen oder Wohnräume nach § 1 Abs 2 Z 1a MRG. -/
  | wohnraumNachMrgAbs2Z1a
  /-- cc) Wohnung mit einer sozialen Einrichtung oder Betreuungs- oder Pflegekraft. -/
  | betreuung
  /-- dd) Sanierung in größerem Umfang binnen 18 Monaten. -/
  | sanierung
  /-- ee) Studentenheim, kurzfristiger Gastvertrag. -/
  | studentenheimGast
  deriving DecidableEq, Repr

/-- Mindestdauer in Monaten bei einer Ausnahme: bei aa) zwei Monate (Wortlaut), bei den übrigen nennt die
    lit c keine Mindestdauer (0). Ohne Ausnahme der Wortlaut des WGG (36), nicht die fünf Jahre des MRG.

    @key p20/abs1/z1/litc/litaa p20/abs1/z1/litc/litbb p20/abs1/z1/litc/litcc p20/abs1/z1/litc/litdd p20/abs1/z1/litc/litee

    @key p20/abs1/z1/litc/s1 -/
def mindestdauer : Option Ausnahme → Nat
  | none => mindestbefristungMonate
  | some .beherbergungOderHeim => 2
  | some _ => 0

/-- § 20 Abs 1 Z 1 lit c: Ist die Befristung von `dauerMonate` zulässig? Mit einer Ausnahme nach der
    lit c entscheidet deren Mindestdauer. Ohne Ausnahme: unter drei Jahren nie (`some false`), ab fünf
    Jahren immer (`some true`); dazwischen fällt der Wortlaut des WGG (zulässig) und der des MRG für
    Unternehmer (unzulässig) auseinander, das Modell entscheidet nicht (`none`).

    @key p20/abs1/z1/litc/satz1 -/
def befristungZulaessig (dauerMonate : Nat) (ausnahme : Option Ausnahme) : Option Bool :=
  match ausnahme with
  | none =>
      if dauerMonate < mindestbefristungMonate then some false
      else if mindestbefristungMrgUnternehmerMonate ≤ dauerMonate then some true
      else none
  | some a => some (decide (mindestdauer (some a) ≤ dauerMonate))

/-- Art der Auflösung (§ 20 Abs 5 Z 4). -/
inductive Aufloesung where
  | einvernehmlich
  | kuendigungDurchMieter
  | uebrige
  deriving DecidableEq, Repr

/-- Frist zur Anzeige des Ersatzanspruchs (§ 20 Abs 5 Z 4). -/
inductive Frist where
  | tage (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- § 20 Abs 5 Z 4: 14 Tage bei einvernehmlicher Auflösung (ab Abschluss) und bei Kündigung durch den
    Mieter (ab Zustellung); sonst zwei Monate ab Rechtskraft des Räumungstitels (oder früher bei
    Zurückstellung). Annahme: Das Verhältnis wird nach dem 30. September 2006 aufgelöst (§ 39 Abs 29).

    @key p20/abs5/z4/satz1 p20/abs5/z4/lita p20/abs5/z4/litb p20/abs5/z4/litc -/
def anzeigefrist : Aufloesung → Frist
  | .einvernehmlich => .tage 14
  | .kuendigungDurchMieter => .tage 14
  | .uebrige => .monate 2

/-- Art der Aufwendung (§ 20 Abs 5 Z 1): Abschreibung je vollendetem Jahr ein Zehntel (lit a), ein Bruchteil
    aus der Laufzeit der Förderung (lit b) oder ein Zwanzigstel (lit c). -/
inductive Aufwand where
  /-- Lit a: Aufwendungen nach Z 2 lit a und b (Leitungen, Anlagen, Heizung; Fußboden). -/
  | zehntel
  /-- Lit b: geförderte Aufwendungen, Laufzeit der Förderung in Jahren (mindestens 1). -/
  | gefoerdert (laufzeitJahre : Nat)
  /-- Lit c: sonst. -/
  | zwanzigstel
  deriving DecidableEq, Repr

/-- § 20 Abs 5 Z 1 lit a bis c: Jahre, nach denen vollständig abgeschrieben ist (ein Zehntel, ein Bruchteil aus der
    Förderungslaufzeit, ein Zwanzigstel).

    @key p20/abs5/z1/lita p20/abs5/z1/litb p20/abs5/z1/litc -/
def Aufwand.jahre : Aufwand → Nat
  | .zehntel => 10
  | .gefoerdert n => max 1 n
  | .zwanzigstel => 20

/-- § 20 Abs 5 Z 1: Aufwand in Cent, vermindert um die Abschreibung je vollendetem Jahr (abgerundet).

    @key p20/abs5/z1/satz2 -/
def abschreibung (aufwandCent : Nat) (art : Aufwand) (vollendeteJahre : Nat) : Nat :=
  aufwandCent * (art.jahre - min vollendeteJahre art.jahre) / art.jahre

/-- § 20 Abs 5 Satz 1: Fällt die Aufwendung „in den letzten zwanzig Jahren vor“ die Beendigung? Ein Rückblickszeitraum, der auf den
    Tag zählt: eine Aufwendung genau zwanzig Jahre vor der Beendigung noch, eine um einen Tag ältere nicht. Ein freier Tag
    verschiebt nichts. -/
def inLetzten20Jahren (aufwandTag beendigung : Datum) : Bool :=
  Datum.le aufwandTag beendigung && Datum.le beendigung (Datum.plusJahre aufwandTag 20)

/-- § 20 Abs 5 Z 1: Ersatz in Cent: Aufwand, vermindert um die Abschreibung je vollendetem Jahr zwischen Aufwendung und
    Beendigung (ein Jahr ist mit dem Jahrestag vollendet). Kein
    Anspruch (0), wenn die Aufwendungen vor mehr als zwanzig Jahren vor Beendigung gemacht wurden. Annahme: Beendigung nach dem
    28. Februar 2011. Erst dann liegt keine Aufwendung der letzten zwanzig Jahre vor dem 1. März 1991; für ungeförderte Aufwendungen
    nach dem 1. Jänner 1982 und vor dem 1. März 1991 gilt nach Art 5 Abs 3 Z 1 lit c BGBl. Nr. 68/1991 ein Zwanzigstel ohne
    Rechnungserfordernis (`UebergangNovellen.ersatzregel1991`), auch wo sonst ein Zehntel gälte.

    @key p20/abs5/z1/satz1 p20/abs5/z1/satz2 -/
def ersatz (aufwandCent : Nat) (art : Aufwand) (aufwandTag beendigung : Datum) : Nat :=
  if inLetzten20Jahren aufwandTag beendigung then
    abschreibung aufwandCent art (Datum.lebensalter aufwandTag beendigung)
  else 0

/-! ## § 20 Abs 1: welche Bestimmungen des MRG gelten -/

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 20 Abs 1 Satz 1: Gelten die Regeln des Abs 1? Ja bei einem Miet- oder Nutzungsvertrag über eine Wohnung oder einen
    Geschäftsraum in einer Baulichkeit, die die Bauvereinigung im eigenen Namen errichtet hat oder auf die § 20a zutrifft; sonst
    sagt der Satz nichts.

    @key p20/abs1/satz1 -/
def abs1Anwendbar (mietOderNutzungsvertrag wohnungOderGeschaeftsraum errichtetImEigenenNamen voraussetzungen20a : Bool) : Wertung :=
  if mietOderNutzungsvertrag && wohnungOderGeschaeftsraum && (errichtetImEigenenNamen || voraussetzungen20a) then .ja else .offen

/-- Die in § 20 Abs 1 Z 1 lit a und b genannten Bestimmungen des MRG, zusammengefasst, wo sie gleich behandelt werden. -/
inductive MrgBestimmung where
  | p2 | p3bis6 | p7bis9 | p10 | p11 | p12bis14 | p13Abs3Satz2 | p15 | p15abis16a | p16b | p17bis18b | p18cAbs1u3u4 | p18cAbs2
  | p19u20 | p21Abs1Z7u6 | p21Sonst | p22 | p23 | p24Grundsaetze | p24Sonst | p25bis36 | p37bis40 | p41u42a | p43u45u47 | p46
  | p46abis46c | p49a | p52a
  deriving DecidableEq, Repr

/-- Geltung einer MRG-Bestimmung nach § 20 Abs 1. -/
inductive Geltung where
  | gilt
  | giltNicht
  /-- Nur mit der im WGG genannten Maßgabe. -/
  | nachMassgabe
  | offen
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Z 1 lit a und b: die Aufzählung der ausgeschlossenen (lit a) und anzuwendenden (lit b, auch wo § 1 MRG anderes
    bestimmt) Bestimmungen; die §§ 37 bis 40 MRG nur nach Maßgabe des § 22 WGG, § 15 MRG mit der Maßgabe zum Hauptmietzins,
    § 46 Abs 2 MRG nach Maßgabe der §§ 13 Abs 4 und 6 und 39 Abs 18 Z 2.

    @key p20/abs1/z1/lita p20/abs1/z1/litb/satz1 p20/abs1/z1/litb/satz2 -/
def mrgNachLitAB : MrgBestimmung → Geltung
  | .p3bis6 | .p10 | .p13Abs3Satz2 | .p15abis16a | .p17bis18b | .p18cAbs1u3u4 | .p19u20 | .p21Abs1Z7u6 | .p22 | .p24Grundsaetze
  | .p43u45u47 => .giltNicht
  | .p15 | .p37bis40 | .p46 => .nachMassgabe
  | _ => .gilt

/-- § 20 Abs 1 Z 1 bis 3: Geltung für die Lage des Gegenstands. Z 2 ordnet die lit a und b an, der Schlussteil der Z 3 ‚§§ 15h bis
    20 Abs. 1 Z 1 lit. b‘ sinngemäß, also ebenfalls die lit a und b (nicht die lit c); diese Lage wird deshalb wie Z 2 gerechnet
    (‚sinngemäß‘). Z 1 lit c schließt die §§ 12 bis 14 MRG ‚abweichend von lit. b‘ aus.

    Lesart zu lit c: Der Ausschluss trifft nur die Verträge der Ausnahmen aa) bis ee); sonst gelten die §§ 12 bis 14 MRG (lit b).
    Gründe: Träfe er alle Verträge, wäre die Nennung der §§ 11 bis 14 in lit b ohne Inhalt (§ 11 ist dort ausgenommen), und § 20
    Abs 4 setzt bei Genossenschaften den Eintritt nach § 12 oder § 14 MRG voraus. Gegenlesart: lit c steht neben lit b als eigene
    Abweichung und nimmt die §§ 12 bis 14 MRG für jeden Vertrag aus; der Satzbau allein schließt das nicht aus. RS0133811 wendet
    § 14 Abs 2 MRG an, entscheidet die Frage aber nicht ausdrücklich.

    In den Lagen Z 2a (Verweis auf § 1 MRG) und Z 2b (die in Z 3 genannten Bestimmungen dieses Bundesgesetzes, nicht des MRG) offen.

    @key p20/abs1/z1/litc/satz1 p20/abs1/z2 -/
def mrgGeltung (lage : Lage) (ausnahme : Option Ausnahme) (b : MrgBestimmung) : Geltung :=
  match lage with
  | .eigentumBauvereinigung =>
      if b = .p12bis14 ∧ ausnahme.isSome then .giltNicht else mrgNachLitAB b
  | .wohnungseigentumBauvereinigung | .eigentumsuebergang => mrgNachLitAB b
  | _ => .offen

/-- Gilt der Richtwertmietzins (§§ 15a bis 16a MRG)? Abgeleitet aus `mrgGeltung`: in den Lagen Z 1, Z 2 und Z 3 nein (lit a), in den
    Lagen Z 2a und Z 2b nicht entschieden (`none`). Die Ausnahmen nach lit c betreffen nur die §§ 12 bis 14 MRG.

    @key p20/abs1/z1/satz1 -/
def richtwertMietzinsAnwendbar (lage : Lage) : Option Bool :=
  match mrgGeltung lage none .p15abis16a with
  | .gilt => some true
  | .giltNicht => some false
  | _ => none

theorem mrg_geltung_beispiele :
    mrgGeltung .eigentumBauvereinigung none .p16b = .gilt ∧ mrgGeltung .eigentumBauvereinigung none .p17bis18b = .giltNicht ∧
    mrgGeltung .eigentumBauvereinigung none .p37bis40 = .nachMassgabe ∧ mrgGeltung .eigentumBauvereinigung none .p46 = .nachMassgabe ∧
    mrgGeltung .eigentumBauvereinigung none .p12bis14 = .gilt ∧
    mrgGeltung .eigentumBauvereinigung (some .sanierung) .p12bis14 = .giltNicht ∧
    mrgGeltung .eigentumBauvereinigung (some .sanierung) .p16b = .gilt ∧
    mrgGeltung .wohnungseigentumBauvereinigung (some .sanierung) .p12bis14 = .gilt ∧
    mrgGeltung .eigentumsuebergang none .p16b = .gilt ∧
    mrgGeltung .eigentumsuebergang (some .sanierung) .p12bis14 = .gilt ∧
    mrgGeltung .eigentumsuebergang none .p17bis18b = .giltNicht ∧
    mrgGeltung .sonstNachtraeglichWE none .p16b = .offen ∧ mrgGeltung .eigentumZugunstenMieter none .p16b = .offen ∧
    abs1Anwendbar true true false true = .ja ∧ abs1Anwendbar true true false false = .offen ∧
    abs1Anwendbar false true true false = .offen ∧ abs1Anwendbar true false true false = .offen := by decide

/-! ## § 20 Abs 5: Voraussetzungen, Ausschluss und Verbesserung der Anzeige -/

/-- § 20 Abs 5 Satz 1: Anspruch dem Grunde nach bei Aufwendungen der letzten zwanzig Jahre in der überlassenen Wohnung zur
    wesentlichen Verbesserung (§ 9 MRG), die über die Nutzungsdauer hinaus wirksam und von Nutzen sind. Für anderes als eine
    Wohnung sagt der Satz nichts (offen).

    @key p20/abs5/satz1 -/
def ersatzVoraussetzungen (wohnung : Bool) (aufwandTag beendigung : Datum) (wesentlicheVerbesserung wirksamUndNuetzlich : Wertung) : Wertung :=
  if wohnung then
    Wertung.und (Wertung.ofBool (inLetzten20Jahren aufwandTag beendigung)) (Wertung.und wesentlicheVerbesserung wirksamUndNuetzlich)
  else .offen

/-- Art der Verbesserung nach § 20 Abs 5 Z 2. -/
inductive Verbesserungsart where
  /-- Lit a: Leitungen und sanitäre Anlagen, Heizung, schadhafte Heiztherme oder Warmwasserboiler. -/
  | leitungenOderHeizung
  /-- Lit b: gänzliche Erneuerung eines schadhaft gewordenen Fußbodens. -/
  | fussboden
  /-- Lit c: andere gleich wesentliche Verbesserungen (Wertung). -/
  | andere (gleichWesentlich : Wertung)
  deriving DecidableEq, Repr

/-- § 20 Abs 5 Z 2: Ist die Aufwendung ersatzfähig? Lit a und b ja (die dort verlangte Ausstattung als erfüllt angenommen), lit c
    nach der Wertung.

    @key p20/abs5/z2/satz1 p20/abs5/z2/lita p20/abs5/z2/litb p20/abs5/z2/litc -/
def ersatzfaehig : Verbesserungsart → Wertung
  | .leitungenOderHeizung => .ja
  | .fussboden => .ja
  | .andere w => w

/-- § 20 Abs 5 Z 3: Kein Anspruch, wenn die Zustimmung berechtigt verweigert oder an die Wiederherstellung gebunden wurde oder
    die Bauvereinigung mangels Anzeige das eine oder andere nicht tun konnte; sonst sagt der Satz nichts.

    @key p20/abs5/z3 -/
def ersatzAusgeschlossen (zustimmungBerechtigtVerweigert anWiederherstellungGebunden mangelsAnzeigeVerhindert : Bool) : Wertung :=
  if zustimmungBerechtigtVerweigert || anWiederherstellungGebunden || mangelsAnzeigeVerhindert then .ja else .offen

/-- § 20 Abs 5 Z 4a: Ist eine rechtzeitige, aber mangelhafte Anzeige verloren? Nur wenn der Aufforderung zur Verbesserung mit
    einer Frist von mindestens 14 Tagen nicht fristgerecht nachgekommen wird (`aufforderungsFristTage`: gesetzte Frist, `none`:
    keine Aufforderung). Annahme: Das Verhältnis wird nach dem 30. September 2006 aufgelöst (§ 39 Abs 29).

    @key p20/abs5/z4a/satz1 p20/abs5/z4a/satz2 -/
def verlustWegenMangel (aufforderungsFristTage : Option Nat) (fristgerechtVerbessert : Bool) : Wertung :=
  match aufforderungsFristTage with
  | none => .nein
  | some t => Wertung.ofBool (decide (14 ≤ t) && !fristgerechtVerbessert)

/-- § 39 Abs 29: Gelten die Anzeigefristen und die Verbesserung (`anzeigefrist`, `verlustWegenMangel`) für ein am Tag aufgelöstes
    Verhältnis? Bei Auflösung nach dem 30. September 2006 ja; für frühere sagt der Absatz nichts (offen).

    @key p39/abs29 -/
def neueFristenAnwendbar29 (aufloesung : Datum) : Wertung := if Datum.lt ⟨2006, 9, 30⟩ aufloesung then .ja else .offen

theorem abs29_grenztage :
    neueFristenAnwendbar29 ⟨2006, 9, 30⟩ = .offen ∧ neueFristenAnwendbar29 ⟨2006, 10, 1⟩ = .ja := by decide

/-- § 20 Abs 5 Z 6: Ein Verzicht im Voraus ist unwirksam; über spätere Verzichte sagt der Satz nichts.

    @key p20/abs5/z6 -/
def verzichtWirksam (imVoraus : Bool) : Wertung := if imVoraus then .nein else .offen

theorem abs5_beispiele :
    ersatzVoraussetzungen true ⟨2020, 3, 10⟩ ⟨2040, 3, 10⟩ .ja .ja = .ja ∧
    ersatzVoraussetzungen true ⟨2020, 3, 10⟩ ⟨2040, 3, 11⟩ .ja .ja = .nein ∧
    ersatzVoraussetzungen true ⟨2020, 3, 10⟩ ⟨2025, 3, 10⟩ .offen .ja = .offen ∧
    ersatzVoraussetzungen true ⟨2020, 3, 10⟩ ⟨2025, 3, 10⟩ .ja .nein = .nein ∧
    ersatzVoraussetzungen false ⟨2020, 3, 10⟩ ⟨2025, 3, 10⟩ .ja .ja = .offen ∧
    ersatzfaehig .leitungenOderHeizung = .ja ∧ ersatzfaehig .fussboden = .ja ∧ ersatzfaehig (.andere .offen) = .offen ∧
    ersatzAusgeschlossen true false false = .ja ∧ ersatzAusgeschlossen false true false = .ja ∧
    ersatzAusgeschlossen false false true = .ja ∧ ersatzAusgeschlossen false false false = .offen ∧
    verlustWegenMangel (some 14) false = .ja ∧ verlustWegenMangel (some 13) false = .nein ∧
    verlustWegenMangel (some 14) true = .nein ∧ verlustWegenMangel none false = .nein ∧
    verzichtWirksam true = .nein ∧ verzichtWirksam false = .offen := by decide

/-- § 20 Abs 1 Z 1 lit a und b, die ganze Aufzählung: ausgeschlossen (lit a) und nur nach Maßgabe anzuwenden sind genau diese. -/
theorem mrg_listen :
    ([.p2, .p3bis6, .p7bis9, .p10, .p11, .p12bis14, .p13Abs3Satz2, .p15, .p15abis16a, .p16b, .p17bis18b, .p18cAbs1u3u4,
      .p18cAbs2, .p19u20, .p21Abs1Z7u6, .p21Sonst, .p22, .p23, .p24Grundsaetze, .p24Sonst, .p25bis36, .p37bis40, .p41u42a,
      .p43u45u47, .p46, .p46abis46c, .p49a, .p52a] : List MrgBestimmung).filter (fun b => mrgNachLitAB b = .giltNicht) =
      [.p3bis6, .p10, .p13Abs3Satz2, .p15abis16a, .p17bis18b, .p18cAbs1u3u4, .p19u20, .p21Abs1Z7u6, .p22, .p24Grundsaetze,
        .p43u45u47] ∧
    ([.p2, .p3bis6, .p7bis9, .p10, .p11, .p12bis14, .p13Abs3Satz2, .p15, .p15abis16a, .p16b, .p17bis18b, .p18cAbs1u3u4,
      .p18cAbs2, .p19u20, .p21Abs1Z7u6, .p21Sonst, .p22, .p23, .p24Grundsaetze, .p24Sonst, .p25bis36, .p37bis40, .p41u42a,
      .p43u45u47, .p46, .p46abis46c, .p49a, .p52a] : List MrgBestimmung).filter (fun b => mrgNachLitAB b = .nachMassgabe) =
      [.p15, .p37bis40, .p46] := by decide

/-- Die Entgeltregeln fehlen nur in Z 2a. -/
theorem entgeltregeln_ausser_2a (l : Lage) : entgeltregelnGelten l = false ↔ l = .eigentumZugunstenMieter := by
  cases l <;> simp [entgeltregelnGelten]

/-- Im Eigentum der Bauvereinigung gilt kein Richtwertmietzins. -/
theorem richtwert_nicht_bei_z1 : richtwertMietzinsAnwendbar .eigentumBauvereinigung = some false := rfl

/-- Der Wortlaut des WGG (drei Jahre) entspricht der Mindestbefristung des MRG für private Vermieter. -/
theorem wgg_gleich_mrg_privat : mindestbefristungMonate = MRG.Mietvertrag.mindestbefristungMonate false := rfl

/-- Das MRG verlangt für Unternehmer als Vermieter mehr als der Wortlaut des WGG: Widerspruch, der offen
    bleibt. -/
theorem mrg_unternehmer_laenger : mindestbefristungMonate < MRG.Mietvertrag.mindestbefristungMonate true := by
  decide

/-- Ohne Ausnahme ist das Ergebnis genau im Streitbereich von drei bis unter fünf Jahren offen. -/
theorem befristung_strittig (d : Nat) :
    befristungZulaessig d none = none ↔ 36 ≤ d ∧ d < 60 := by
  have h60 : mindestbefristungMrgUnternehmerMonate = 60 := by decide
  have h36 : mindestbefristungMonate = 36 := rfl
  unfold befristungZulaessig
  rw [h60, h36]
  by_cases h1 : d < 36
  · simp [h1] <;> omega
  · by_cases h2 : 60 ≤ d
    · simp [h1, h2] <;> omega
    · simp [h1, h2] <;> omega

/-- Mit einer Ausnahme nach lit c ist das Ergebnis nie offen. -/
theorem befristung_ausnahme_entschieden (d : Nat) (a : Ausnahme) :
    (befristungZulaessig d (some a)).isSome = true := by
  simp [befristungZulaessig]

/-- Eine Ausnahme verlangt nie mehr Mindestdauer als die Regel. -/
theorem ausnahme_nie_mehr (a : Ausnahme) : mindestdauer (some a) ≤ mindestdauer none := by
  cases a <;> simp [mindestdauer, mindestbefristungMonate]

/-- Die Abschreibung nimmt nie mehr als den Aufwand. -/
theorem abschreibung_le (a : Nat) (art : Aufwand) (j : Nat) : abschreibung a art j ≤ a := by
  unfold abschreibung
  have hp : 0 < art.jahre := by cases art <;> simp [Aufwand.jahre] <;> omega
  calc a * (art.jahre - min j art.jahre) / art.jahre ≤ a * art.jahre / art.jahre :=
        Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
    _ = a := Nat.mul_div_cancel _ hp

/-- § 20 Abs 5: Eine Aufwendung am Tag der Beendigung liegt im Rückblickszeitraum, eine danach nicht. -/
theorem aufwendung_am_beendigungstag :
    inLetzten20Jahren ⟨2024, 3, 10⟩ ⟨2024, 3, 10⟩ = true ∧ inLetzten20Jahren ⟨2024, 3, 11⟩ ⟨2024, 3, 10⟩ = false := by
  decide +kernel

/-- Der Ersatz ist nie höher als der Aufwand. -/
theorem ersatz_le (a : Nat) (art : Aufwand) (tag beendigung : Datum) : ersatz a art tag beendigung ≤ a := by
  unfold ersatz
  split
  · exact abschreibung_le _ _ _
  · omega

/-- Mit den vollendeten Jahren sinkt der Ersatz nie. -/
theorem ersatz_mono (a : Nat) (art : Aufwand) {j k : Nat} (h : j ≤ k) : abschreibung a art k ≤ abschreibung a art j := by
  unfold abschreibung
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))

/-- Nach Ablauf der Laufzeit der Abschreibung ist nichts mehr zu ersetzen. -/
theorem ersatz_nach_laufzeit (a : Nat) (art : Aufwand) (j : Nat) (h : art.jahre ≤ j) : abschreibung a art j = 0 := by
  unfold abschreibung
  have : art.jahre - min j art.jahre = 0 := by omega
  simp [this]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Entgeltregeln: beide Ausgänge. Richtwert: `some false` und `none`. -/
example : entgeltregelnGelten .eigentumBauvereinigung = true ∧ entgeltregelnGelten .eigentumZugunstenMieter = false ∧
    entgeltregelnGelten .eigentumsuebergang = true ∧
    richtwertMietzinsAnwendbar .eigentumBauvereinigung = some false ∧
    richtwertMietzinsAnwendbar .wohnungseigentumBauvereinigung = some false ∧
    richtwertMietzinsAnwendbar .eigentumsuebergang = some false ∧
    richtwertMietzinsAnwendbar .eigentumZugunstenMieter = none ∧
    richtwertMietzinsAnwendbar .sonstNachtraeglichWE = none := by decide

/-- Befristung: 24 Monate ohne Ausnahme unzulässig, 36 und 48 Monate offen (Wortlaut WGG gegen MRG), 60
    zulässig; bei Sanierung (dd) 6 Monate zulässig; im Beherbergungsbetrieb (aa) mindestens zwei
    Monate: 1 Monat nicht, 2 ja. -/
example : befristungZulaessig 24 none = some false ∧ befristungZulaessig 36 none = none ∧
    befristungZulaessig 48 none = none ∧ befristungZulaessig 60 none = some true ∧
    befristungZulaessig 6 (some .sanierung) = some true ∧
    befristungZulaessig 1 (some .beherbergungOderHeim) = some false ∧
    befristungZulaessig 2 (some .beherbergungOderHeim) = some true := by decide

/-- Issue #62: Ein Vertrag auf vier Jahre ohne Ausnahme bleibt offen (`none`); mit drei Jahren minus einem
    Monat unzulässig, mit fünf Jahren zulässig (beide Seiten der offenen Spanne). -/
theorem vier_jahre_offen :
    befristungZulaessig 48 none = none ∧ befristungZulaessig 35 none = some false ∧
    befristungZulaessig 59 none = none ∧ befristungZulaessig 60 none = some true := by decide

example : anzeigefrist .einvernehmlich = .tage 14 ∧ anzeigefrist .kuendigungDurchMieter = .tage 14 ∧
    anzeigefrist .uebrige = .monate 2 := by decide

/-- Mieterinvestition 5000 Euro am 10. 3. 2020 (Zehntel): vor dem vierten Jahrestag 3500, ab ihm 3000 Euro Ersatz, ab dem
    zehnten nichts; sonstige Verbesserung (Zwanzigstel) nach 10 Jahren 2500 Euro; gefördert mit 15 Jahren Laufzeit nach 5 Jahren
    3333,33 Euro (abgerundet). Die Zwanzigjahresgrenze zählt auf den Tag: mit 30 Jahren Förderungslaufzeit gibt es am 10. 3. 2040 (ein
    Samstag) noch Ersatz, am Montag, 12. 3. 2040, keinen; der freie Tag verschiebt nichts. -/
theorem ersatz_beispiele :
    ersatz 500000 .zehntel ⟨2020, 3, 10⟩ ⟨2024, 3, 9⟩ = 350000 ∧ ersatz 500000 .zehntel ⟨2020, 3, 10⟩ ⟨2024, 3, 10⟩ = 300000 ∧
    ersatz 500000 .zehntel ⟨2020, 3, 10⟩ ⟨2030, 3, 10⟩ = 0 ∧ ersatz 500000 .zwanzigstel ⟨2020, 3, 10⟩ ⟨2030, 3, 10⟩ = 250000 ∧
    ersatz 500000 (.gefoerdert 15) ⟨2020, 3, 10⟩ ⟨2025, 3, 10⟩ = 333333 ∧
    ersatz 500000 (.gefoerdert 30) ⟨2020, 3, 10⟩ ⟨2040, 3, 10⟩ = 166666 ∧
    ersatz 500000 (.gefoerdert 30) ⟨2020, 3, 10⟩ ⟨2040, 3, 11⟩ = 0 ∧
    ersatz 500000 (.gefoerdert 30) ⟨2020, 3, 10⟩ ⟨2040, 3, 12⟩ = 0 := by decide +kernel

/-- Die Ausnahmen bb bis ee nennen keine Mindestdauer; eine Förderungslaufzeit zählt mindestens ein Jahr. -/
theorem mindestdauer_und_laufzeit :
    mindestdauer (some .sanierung) = 0 ∧ mindestdauer (some .betreuung) = 0 ∧ (Aufwand.gefoerdert 0).jahre = 1 ∧
    (Aufwand.gefoerdert 1).jahre = 1 := by decide

end AustrianLawLean.WGG.Mietrecht
