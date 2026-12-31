# Review: K-KBBG §§ 4, 6 bis 9, 16, 26a bis 35 (Bewilligung, Aufsicht, Anstellung)

Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, gegen den gespeicherten Gesamttext (Stand 29. 12. 2026),
ohne RIS-Abfrage und ohne Build (Gegenbeispiele sind am Code nachgerechnet, nicht ausgeführt). Zuerst wurden nur Gesetzestext, die Fragesätze und die Signaturen gelesen.

## Blindvergleich

Die eigenen Antworten auf die sechs Fragen (ja; im August 2026 nein; Hort allein nein; nach angezeigtem Umbau und
Schweigen ja; keine Bewilligung durch Zeitablauf; Aufsicht erst mit Anmeldung) stimmen mit dem Modell überein. Ebenso
die Grenztage: Fristende 8. 5. 2027 (Samstag) mit `offen` bis 10. 5., vier Wochen nach § 34 Abs 5, die Fassungsgrenze
31. 8. / 1. 9. 2026 bei §§ 6, 28 und 34. Die Abweichungen stehen unten als Funde.

## Klasse 1 (verdrehte Ungleichung, Rundung)

Keine.

## Klasse 2 (sachlicher Widerspruch oder offene Frage im Code entschieden)

### 2.1 Antworten ab 1. Jänner 2027 sind fest, obwohl das Außerkrafttreten ungeklärt ist
`KKBBG/Anstellung.lean`, `ausnahmeHoechstJahre` (Z. 360), `ausnahmeGenehmigungsfaehig`, `untersagungZulaessig` (Z. 373).

Anlage 1: LGBl. Nr. 14/2022 tritt „mit Ablauf des 31. Dezember 2026 außer Kraft“. Ihr Art. II Abs. 2 nennt „§ 34 Abs. 3
oder 5 … in der Fassung des Art. I“; das spricht dafür, dass jedenfalls Teile von § 34 Abs 3 bis 5 aus diesem befristeten
Gesetz stammen. Der Modulkopf nennt die Frage offen, die Funktionen liefern für 2027 aber `some 3` und `some .ja`, und die
Beispiele legen das fest. Ob spätere Novellen die Stellen neu erlassen haben, ist auch hier nicht geprüft.

Vorschlag: LGBl. Nr. 14/2022 und 88/2022 lesen (welche Ziffern, was davon später neu erlassen wurde). Bis dahin für
Stichtage (bei § 34 Abs 5: Informationstage) ab 1. 1. 2027 `some .offen` bzw. `none`.

### 2.2 Kind, das die Einrichtung unbemerkt verlässt: „keine Aufsichtspflicht“
`KKBBG/Aufsicht.lean`, `aufsichtspflicht` (Z. 95), Lesart Z. 41.

§ 16 Abs 1 Satz 2 erweitert („besteht auch außerhalb …, wenn und solange die Kinder unter der Obhut … stehen“); als Ende
nennt Abs 3 nur Übergabe und (lit b) Abmeldung. Gegenbeispiel: `{ musterKind with inDerEinrichtung := false }`
(übernommen, nie übergeben, läuft aus dem Garten) ergibt `some .nein`. Aus der Erweiterung wird durch Umkehrschluss ein
Ende, und `unterObhutDesPersonals` ist ein `Bool` ohne Erklärung, was Obhut ist.

Vorschlag: begonnen, nicht beendet, weder in der Einrichtung noch unter Obhut → `.offen`; `.nein` nur, wenn die Pflicht nie
begonnen hat. Lesart, Docstring und Beispiel anpassen.

## Klasse 3 (überzogen oder nicht mitgeprüft)

### 3.1 § 34 Abs 2 nur halb
`Anstellung.lean`, `dienstverhaeltnisZulaessig` (Z. 357). Der Text verlangt ein kündbares Dienstverhältnis, „das keinen
Anspruch auf Umwandlung in ein unkündbares Dienstverhältnis gibt“. `dienstverhaeltnisZulaessig true true = true` auch
dann, wenn ein solcher Anspruch vereinbart ist.
Vorschlag: dritter Parameter `anspruchAufUmwandlung`, Ergebnis `!oeffentlich || (kuendbar && !anspruch)`.

### 3.2 Ausnahmen vom Geltungsbereich fehlen; Prüfblattzeile „§ 1: no effect“ stimmt nicht
§ 1 Abs 3 nimmt Praxiskindergärten und -horte, ganztägige Schulen, Lernbetreuung, stundenweise Betreuung und andere aus;
Schüler- und Lehrlingsheime gilt das Gesetz nur im 3. Abschnitt. § 26 erfasst dort nur Personal, das Land, Gemeinden oder
Gemeindeverbände anstellen. `betriebZulaessig stichtag false …` antwortet auch für einen Praxiskindergarten `.nein`;
`Leitungsart.hort`/`foerderhort` mit Schülerheim nach §§ 31 bis 33 kennt den privaten Träger nicht. Weder Kopf noch Frage
nennen das.
Vorschlag: in den drei Modulköpfen unter „Nicht modelliert“ (oder als Annahme „Einrichtung fällt unter das Gesetz, § 1
Abs 3, § 26“); Prüfblattzeile berichtigen.

### 3.3 `keine_bewilligung_durch_ablauf` beweist nichts über den Zeitablauf
`Bewilligung.lean`, Z. 236 und Befund Z. 61; `frage_kaernten_schweigen_bewilligung`. Der Satz sagt nur
`betriebZulaessig s false a g = some .nein`; Antrag, Einlangen und Frist kommen nicht vor, „nicht bewilligt“ ist schon
Eingabe. Die Auslegung (§ 6 ordnet anders als § 8 Abs 4 keine Folge des Schweigens an) ist vertretbar, aber nicht
bewiesen.
Vorschlag: Satz in `ohne_bewilligung_kein_betrieb` umbenennen; Befund und Antwort so formulieren: „§ 6 nennt keine Folge
des Schweigens; das Modell kennt deshalb keine Bewilligung durch Zeitablauf.“

### 3.4 `Bewilligung.untersagungZulaessig` verspricht mehr als es prüft
Z. 218. Docstring: „Darf die Landesregierung binnen der Frist untersagen, oder unter Auflagen … genehmigen?“ Die Funktion
prüft keine Frist, und ihre Eingaben bilden Abs 2 ab (Gefährdung), nicht Abs 3 (Auflagen aus Gründen der Sicherheit
„notwendig“).
Vorschlag: Docstring auf den Untersagungsgrund nach Abs 2 beschränken, Frist über `binnenFrist` nennen.

## Klasse 4 (kleinere Unschärfen)

1. **§ 57 fehlt** (Prüfblattzeile „no effect“): § 57 Abs 1 lit a, b und g knüpfen Strafen an Betrieb ohne oder abweichend
   von der Bewilligung, an Anstellung ohne die Erfordernisse und an die nicht gemeldete Auflassung. In keinem der drei
   Köpfe unter „Nicht modelliert“. Vorschlag: eine Zeile.
2. **`nach30`, `altausbildung.praxisMonate`** (Z. 264): LGBl. Nr. 63/2019 Art. II Abs. 5 stellt darauf ab, wer die Praxis
   zum Inkrafttreten „vorweisen“ kann. Das Feld sagt nicht, zu welchem Tag gezählt wird; später erworbene Monate ergäben
   `.ja`. Vorschlag: Doc-Kommentar „Monate bis 30. 7. 2019“.
3. **Verspätete Genehmigung** (`abweichenderBetrieb`): `.genehmigt` nach Fristablauf mit eingehaltenen Nebenbestimmungen
   ergibt `.offen`, obwohl der Betrieb schon durch das Schweigen zulässig war und eingehaltene Auflagen daran nichts
   ändern. Vorschlag: bei `eingehalten = .ja` und abgelaufener Frist `.ja`.
4. **§§ 14a und 14b in § 7 Abs 2** („§§ 10 bis 14“): Das ist eine Lesart, steht aber nur am Docstring von
   `aufnahmeUntersagen`, nicht unter `## Lesart`.
5. **`antragRechtzeitig` / `anzeigeRechtzeitig`**: Liegt der Fristtag vor dem 1. 9. 2024, ist auch ein Antrag nach der
   Aufnahme `offen` (`antragRechtzeitig ⟨2027,1,1⟩ ⟨2024,10,1⟩`). Vorschlag: nach dem rechnerischen Tag stets `.nein` oder
   die Einschränkung im Docstring nennen.

## Weitere geprüfte Punkte

`schweigen_bei_aenderung`, `ohne_anzeige`, `hort_ohne_paed_ausbildung`, `ersatz_nur_ohne_geeignete`,
`schulkind_ohne_anmeldung` und `aufsicht_endet_mit_uebergabe` sagen, was ihre Docstrings sagen. Die Prüfblattzeilen zu
§ 16c, § 18 und § 59 Abs 7, 8 und 10 sind für den Modellumfang nachvollziehbar.

## Erledigung

| Fund | Was geschah |
|---|---|
| 2.1 | Für Stichtage ab 1. Jänner 2027 `none` bzw. `offen`; Beispiele angepasst. |
| 2.2 | Begonnen, nicht beendet, außerhalb und ohne Obhut: `offen`. |
| 3.1, 3.2 | Anspruch auf Umwandlung und Ausnahmen vom Geltungsbereich unter „Nicht modelliert“. |
| 3.3, 3.4 | Satz heißt `ohne_bewilligung_kein_betrieb` und ist ausgewiesen; Docstring auf den Untersagungsgrund beschränkt. |
| Klasse 4 | § 57 genannt, Stichtag der Praxiszeit und §§ 14a, 14b vermerkt, verspätete Genehmigung bei eingehaltenen Nebenbestimmungen `ja`, Docstring zur Rechtzeitigkeit. |
| Nachtrag, § 8 Abs 4 Satz 2 | Das Schweigen gab nach drei Monaten immer `ja`. Ob die Frist nach dem sinngemäß geltenden Kärntner Dienstleistungsgesetz unverändert lief, ist nun eine Eingabe; ohne `ja` bleibt es `offen`. Dessen §§ 8 und 9 sind nicht gelesen. |
