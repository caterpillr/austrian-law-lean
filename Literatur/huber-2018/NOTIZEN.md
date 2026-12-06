# Notizen für das Paper: Huber 2018, Dual-Use-Verträge (AP 100)

Material, kein Paper-Text. Inoffiziell, keine Rechtsauskunft. Der Aufsatz ist Gegenstand der Untersuchung, nie Beleg.

## Quelle und Lizenz

Katharina Huber, Dual-Use-Verträge: Überlegungen zum Verbraucherbegriff und zur rechtsaktübergreifenden Auslegung,
Austrian Law Journal (ALJ) 2018, 89–113, DOI 10.25364/01.5:2018.2.2. PDF
<https://unipub.uni-graz.at/alj/download/pdf/3310537> (abgerufen am 6. 12. 2026), ganz gelesen (`pdftotext`).
**Lizenz, zwei Angaben:** Der Kopf des PDF nennt „(CC-BY) 3.0 license“, die Titelaufnahme bei uniPUB Graz
(`unipub.uni-graz.at/alj/content/titleinfo/3310537`) „Creative Commons Namensnennung 4.0 International“
(`licenses/by/4.0`). Beide Fassungen erlauben Nachnutzung mit Namensnennung; im Paper beide nennen, vor der
Veröffentlichung bei der Redaktion klären. Seitenangaben unten nach der Zählung der Zeitschrift (89 bis 113).

## Zuordnung Aufsatzabschnitt → Lean

Dateien: Modell `AustrianLawLean/KSchG/GemischterZweck.lean` (Recht, ohne den Aufsatz), Argument
`AustrianLawLean/Literatur/Huber2018/Argument.lean` (importiert das Modell, nie umgekehrt), Fragen
`AustrianLawLean/Fragen/GemischterZweck.lean`.

| Aufsatz | Lean (Namespace `Literatur.Huber2018`) |
|---|---|
| IV.A.1 Wortlaut, Geschichte (S. 93 f) | `Welt.wortlautLegtGewichtungFest`, `Welt.historieErzwingtAusschliesslichkeit` |
| IV.A.2.a Gruber/Bay Wa (S. 94 f) | `R_gruber`, `gruber_nicht_per_se` |
| IV.A.2.b VRRL, Erwägungsgrund 17, Kohärenz (S. 95 bis 106) | `R_erwGr`, `R_kohaerenz`, `R_gleicheBegriffe`, `systematik_spricht_fuer_ueberwiegen`, `objektiv_genuegt_ist_noetig` |
| IV.A.3 Zweck (S. 106 f) | `R_telos`, `telos_spricht_fuer_ueberwiegen` |
| IV.A.4 Zwischenfazit (S. 107) | `R_guteGruende`, `gute_gruende_aus_systematik`, `gute_gruende_aus_teleologie` |
| IV.B.1 richtlinienkonforme Auslegung (S. 108 f) | `R_vorrang`, `kschg_bedingt`, `kschg_unbedingt`, `R_mindest`, `zulaessig_ueber_mindestharmonisierung` |
| IV.B.2 autonom-nationales Recht (S. 109) | `autonom_national_ist_ausschliesslichkeit`, `mittellosung_nicht_festgelegt` |
| IV.B.3 § 344 UGB (S. 110 bis 112) | `R_344`, `analog344_nicht`, `K_344`, `huber_praemissen_unvertraeglich_mit_344`, `unabhaengig_von_344` |
| IV, Schluss, Fertigparkett (S. 112) | `fertigparkett_weicht_ab`, `aufspaltung_widerspricht_these` |
| V Zusammenfassung (S. 112 f) | Teil 1 und Teil 2 insgesamt; `praemissen_erfuellbar` (Nicht-Leerheit) |

Modellierung: Auslegungsargumente sind Felder der Struktur `Welt` (Prop) mit Seite und Zitat im Docstring, die Schlüsse
Regeln `R_…`. Geprüft wird, was aus was folgt, nicht ob die Auslegung stimmt.

## Befunde (1) bis (4), mit Satznamen

1. **Welche Folgerung aus welchen Prämissen.** Drei unabhängige Stützen für „die Überwiegensregel spricht für die
   Verbrauchereigenschaft“: Systematik (`systematik_spricht_fuer_ueberwiegen`, sieben Annahmen und drei Regeln), Zweck
   (`telos_spricht_fuer_ueberwiegen`, zwei), Abwehr des Gruber-Tests (`gruber_nicht_per_se`, zwei). Daraus folgt nur
   „gute Gründe“ (`gute_gruende_aus_systematik`, `gute_gruende_aus_teleologie`); zur Regel für § 1 KSchG wird es erst
   bedingt: falls die Richtlinie das Überwiegen verlangt (`kschg_bedingt`).
2. **Lücken und ergänzte Prämissen.** (a) Objektive Kohärenzgründe genügen ohne subjektiven Willen
   (`objektiv_genuegt_ist_noetig`; S. 106 stellt fest, es gebe keine subjektiven Anhaltspunkte; Huber stellt die Frage selbst, S. 99,
   und antwortet mit der Vereinigungstheorie, S. 99 f, 106: Lücke im Schluss, kein Schweigen; das Gegenmodell bestätigt nur, dass die
   Formalisierung das Disjunkt in `R_kohaerenz` braucht). (b) Von „gute Gründe“
   zum Inhalt der Richtlinie fehlt die Brücke (`bruecke_fehlt`, `ohne_bruecke_nicht_unbedingt`, `kschg_unbedingt`; S. 107
   überlässt die Frage dem EuGH, Fn 130 setzt den Inhalt voraus). (c) Die These „nicht überwiegend ⇒ Verbraucher“ ist nur
   hinreichend; den Gegenschluss „überwiegend ⇒ Unternehmer“ enthält sie nicht (`these_bestimmt_lesart_nicht`).
   (d) „Unabhängig davon, ob § 344 UGB analog gilt“: Huber nennt § 344 selbst Zweifelsregel (S. 110) und stützt die Unabhängigkeit
   auf den Vorrang der richtlinienkonformen Auslegung; die Abhängigkeit von „nur Beweislage“ entsteht erst durch `K_344`, eine Regel der
   Formalisierung, nicht des OGH (`huber_praemissen_unvertraeglich_mit_344`, `unabhaengig_von_344`).
3. **Überflüssige Prämissen.** Für „gute Gründe“ genügt in der Formalisierung Systematik allein oder Zweck allein (Disjunktion in `R_guteGruende` ist Lesart der Formalisierung)
   (`gute_gruende_aus_systematik`, `gute_gruende_aus_teleologie`). Die fehlende ausdrückliche Anordnung zur
   rechtsaktübergreifenden Auslegung (S. 102, 106) und der subjektive Wille kommen in keinem Schluss vor
   (`systematik_spricht_fuer_ueberwiegen`). Für das schwächere „zulässig“ genügen Mindestharmonisierung und Wortsinn
   (`zulaessig_ueber_mindestharmonisierung`); `R_mindest` ist nicht Hubers Schluss (ein Satz, S. 107 f); für ihre eigentliche Folgerung (Vorrang) ist IV.A nicht entbehrlich.
4. **Abweichung von Modell und Rechtsprechung.** Hubers These (bis zur Hälfte beruflich: Verbraucher) ist mit dem
   Gruber-Test unvereinbar, sobald „ganz untergeordnet“ weniger als die Hälfte heißt (`these_unvereinbar_mit_gruber`,
   `these_vertraeglich_mit_grosser_grenze`). Beispiele: Fertigparkett (`fertigparkett_weicht_ab`, 333 Promille
   angenommen), Pkw eines Freiberuflers (`pkw_weicht_ab`, 200 Promille angenommen); Aufspaltung bei teilbarer Leistung
   (`aufspaltung_widerspricht_these`; Huber selbst: „Vorsicht geboten“, S. 112). Modell: `KSchG.GemischterZweck`
   (`ueberwiegen_gegen_vernachlaessigbar`, `fertigparkett_je_nach_lesart`, `pkw_je_nach_lesart`).

Weitere Sätze des Modells: Inklusionen (`inklusion_kette`, nur mit `grenzePromille ≤ 500`, Gegenbeispiel
`beispiel_inklusion_ohne_annahme`), Monotonie (`monoton_beruflicher_anteil`, `monoton_grenze`), Abwärtsverträglichkeit mit
`KSchG.Geltungsbereich` (`abwaerts_privat`, `abwaerts_beruflich`, `bool_ist_sonderfall`), Zweifelsregeln
(`zweifel_gegensaetzlich`).

## Rechtsprechung seit 2018 (alles im RIS gelesen; Zitate stehen im Kopf von `KSchG/GemischterZweck.lean`)

* **7 Ob 94/14w, 18. 2. 2015** („Fertigparkett“, der Anlassfall): Gruber-Kriterium und § 344 UGB; entschieden wurde nur
  die richtlinienkonforme Auslegung des § 932 ABGB (nein, für den Unternehmer); keine Vorlage.
* **RS0065326** (letzte Entscheidung 8 Ob 46/17y, 25. 10. 2017), Beisätze T2, T3, T5: § 344 UGB, „ganz untergeordnete
  Rolle“, Einzelfall.
* **4 Ob 121/19a, 24. 9. 2019** (RS0115515): „Gehört aber ein Geschäft teils zur privaten, teils zur unternehmerischen
  Sphäre, so ist es zur Gänze als Unternehmensgeschäft zu werten“ (Ausschließlichkeit, nicht Gruber).
* **6 Ob 119/21z, 22. 12. 2021** (ebenso 6 Ob 146/21w, 8 Ob 71/21f, 5 Ob 223/21m; Art 17 EuGVVO): Gruber-Kriterium
  unverändert, non liquet zu Lasten des Vertragspartners des Verbrauchers, keine Aufspaltung.
* **RS0129424** (zuletzt 9 Ob 9/26b, 2026): richtlinienkonforme Auslegung des § 932 Abs 2 ABGB nur für Verträge zwischen
  Unternehmern und Verbrauchern.
* **OLG Wien 11 R 8/25i (11. 6. 2025) und 16 R 58/26f (29. 6. 2026)**: einzige Entscheidungen, die „Dual Use“ nennen
  (Linie RS0065326 bzw. Art 17 EuGVVO), Berufungsgerichte.
* Ergebnis: Der OGH hat das Überwiegen nicht übernommen und sich mit Hubers Gegenansicht in keiner gefundenen
  Entscheidung auseinandergesetzt; keine Entscheidung nennt Erwägungsgrund 17 der Verbraucherrechte-RL zur Frage.
  Keine Vollständigkeitsgarantie (RIS-Volltextsuche).
* **Unionsrecht jünger als der Aufsatz:** Erwägungsgrund 22 RL (EU) 2019/771 (Warenkauf) und Erwägungsgrund 17
  RL (EU) 2019/770 überlassen die Frage den Mitgliedstaaten. Die Verbrauchsgüterkauf-RL 1999/44/EG, an deren Inhalt
  Hubers richtlinienkonforme Auslegung hängt, ist ersetzt (`nach_richtlinie_2019_771_greift_vorrang_nicht` zeigt nur Erfüllbarkeit, das Feld `rlFreistellung` hängt nicht an `rlVerlangtUeberwiegen`);
  § 1 Abs 1 VGG verweist auf § 1 KSchG.

## Offene Punkte

* Ob Hubers Annahmen wahr sind, prüft die Formalisierung nicht; die Wahl von 333 und 200 Promille ist angenommen.
* Ob die Verbrauchereigenschaft unionsrechtlich einheitlich zu bestimmen ist: keine EuGH-Entscheidung zum Warenkauf
  gesucht oder bekannt.
* Aufspaltung: 4 Ob 121/19a und 6 Ob 119/21z lehnen die Teilung ab; Kronthaler/Schwangler nur aus Huber Fn 154 (dort S. 251).
* Spannungen im Modul (`## Spannungen`): § 1 KSchG nennt keine Schwelle, der OGH zwei; § 344 UGB (Unternehmer) gegen
  Gruber Rn 50 (Verbraucher) im Zweifel; Erwägungsgrund 17 gegen Erwägungsgrund 22.
* Literaturstand im Aufsatz (P. Bydlinski, Zehentmayer, Kronthaler/Schwangler, Kerschner) nicht im Original gelesen und
  nicht modelliert; nur Hubers Wiedergabe.
* Lizenzangabe (CC BY 3.0 im PDF, 4.0 bei uniPUB) klären.
