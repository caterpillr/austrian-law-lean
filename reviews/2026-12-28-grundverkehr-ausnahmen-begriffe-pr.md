# Review Grundverkehr Ausnahmen und Geltungsbereich (Ktn, OÖ, NÖ, Bgld), 28. 12. 2026
Nur gelesen (kein Build, keine Änderung, kein RIS). Texte: .ris-cache inkl. Gesamtfassungen 26. 12. 2026.

## Klasse 1 (falsche Aussage)
1. Fragen/GrundverkehrAusnahmen.lean, `frage_ktn_hofuebergabe`: „Wer ausländisch ist, braucht zusätzlich die Genehmigung nach dem 3. Abschnitt.“
   § 13 Abs 2 lit c K-GVG: keine Genehmigung für Verträge „zwischen Ehegatten, eingetragenen Partnern, Verwandten in gerader Linie und bis zum zweiten Grad der Seitenlinie sowie mit Wahlkindern“ (auch mit Partner). Die ausländische Tochter braucht sie also nicht; `KGVG.Auslaender` (`angehoerige`) sagt das selbst.
   Fix: „Die Ausländerprüfung ist ein eigener Abschnitt; für die Tochter befreit auch dort § 13 Abs 2 lit c.“ Im PRUEFBLATT steht § 13 zu Unrecht unter „ohne Wirkung“.
2. OoeGVG/Ausnahmen.lean, Docstring `halber_hof_nicht`: „Wer nur einen Anteil überträgt, etwa den halben Hof, begründet weder Alleineigentum der Erwerbenden noch …“
   Falsch: Gehört dem Sohn schon die Hälfte und überträgt die Mutter ihre Hälfte, entsteht durch die Übertragung Alleineigentum (§ 4 Abs 1 lit d). Der Satz beweist nur den Fall `gehoertDanachGanz = false`.
   Fix: „Gehören die Grundstücke den Erwerbenden danach nicht zur Gänze, …“; Lesart zur Anteilsübertragung nennen, Beispiel streichen.

## Klasse 2 (fehlende Bedingung, zu feste Antwort)
3. NoeGVG/Ausnahmen.lean, `giltFuer`, `Objekt.auslaendisch`, `auslaender_immer` („mit jedem Grundstück und jeder Wohnung erfasst“).
   § 15 NÖ GVG: Die Bestimmungen über den Erwerb durch ausländische Personen „gelten nicht für“ Gleichgestellte (EU/EWR, Niederlassungs-, Kapitalverkehrsfreiheit). Ein deutscher Wohnungskäufer ergibt hier `true`.
   Fix: Feld als „ausländische Person, nicht nach § 15 gleichgestellt“ (oder zweites Feld), Docstrings anpassen. Ebenso Hinweis bei Bgld `unterliegt` (`auslaendisch`, § 3).
4. OoeGVG/Ausnahmen.lean, `ergebnis`: hat `stichtag`, aber keine Obergrenze. Ab 1. 1. 2027 gilt § 4 neu (LOO40027112: neue Z 5 in Abs 6, Agrarstruktur); `Genehmigung.ergebnis` bildet die alte Fassung ab und kann für 2027 `.genehmigen` sagen.
   Fix: ab 1. 1. 2027 `none` (zumindest statt `.genehmigen`), Grenzbeispiele 31. 12. / 1. 1.
5. OoeGVG/Ausnahmen.lean, `unterliegt` (und `ohne_bestaetigung_unterliegt`): `some true` allein, weil § 1 Abs 3 nicht greift. Abs 2 verlangt einen Rechtserwerb „unter Lebenden“ der Z 1 bis 6 (nicht Erbschaft, nicht Privatzimmervermietung, nicht Pfandrecht für Banken).
   Fix: in `nichtAusgenommen` umbenennen bzw. `ausserhalbAbs3` ausgeben, oder Art als Eingabe.
6. OoeGVG/Ausnahmen.lean, `litD`: kein `stichtag` (Kopf sagt Fassung ab 28. 7. 2018, frühere nicht modelliert) und keine Erwerbsart: lit d gilt nur „bei der Übertragung des Eigentums“, die Verpachtung des Hofs an das Kind ergäbe `.ja`.
   Fix: `stichtag` (-> `none`) und Eigentum als Eingabe. Ohne Datum antworten auch NÖ `giltFuer` und `anderesGeschaeftPflichtig`: ebenso oder im Kopf sagen.
7. OoeGVG/Ausnahmen.lean, `lebensgefaehrten`: § 2 Abs 8 „durch mindestens drei Jahre hindurch … leben“. Gerechnet wird nur Beginn + 3 Jahre; eine beendete oder unterbrochene Gemeinschaft ergibt `.ja`, wenn `gleichEhe = .ja`.
   Fix: Eingabe „besteht seit `beginn` ununterbrochen bis zum Stichtag“.
8. BglGVG/Ausnahmen.lean, Abschnitt Rechtsprechung: „Ein solches Grundstück ist mit `Nutzung.andere` anzugeben.“
   § 2 Abs 2 Satz 3: Aussetzung der Bewirtschaftung ohne andere Benutzung beendet die Eigenschaft nicht. Eine früher bewirtschaftete, nur noch gemähte Wiese kann `.ausgesetzt` sein. Der Rechtssatz sagt nur, dass die Pflege keine Nutzung ist.
   Fix: „Die bloße Pflege ist keine Nutzung (`.imBetrieb`/`.typisch`); ob `.ausgesetzt` vorliegt, ist damit nicht entschieden.“

## Klasse 3 (schärfen)
9. KGVG/Ausnahmen.lean, `familienAusnahme`: Ehegatte/Partner mit `miterwerb = .partnerDerPerson` gibt `.ja`. Lit d/e haben keine „auch dann“-Klausel (die steht nur in lit f), und der Partner des Ehegatten ist der Abgebende selbst. Fix: nur `.niemand`.
10. KGVG `sachAusnahme`: lit g verlangt Abschluss „durch Miteigentümer“; `miteigentum = .aufhebung` deckt nach dem Feld auch den gemeinsamen Verkauf an Dritte. Lesart nennen (Vertrag unter Miteigentümern) oder dafür `offen`.
11. KGVG lit h: Text nennt „sonstige Überlassung der Nutzung“ (lit c: „Bestandnahme oder sonstige Überlassung“). `.ueberlassung` befreit auch die Pacht; als Lesart nennen.
12. Fragen Ktn (`frage_ktn_stiefsohn`, `_feld_ehefrau`, `_an_onkel`) nutzen `familienAusnahme` ohne Datum; bis 11. 12. 2020 war lit f anders (Neffen nicht genannt). „Seit 12. 12. 2020“ in die Antworten.

## Klasse 4 (Text)
13. Entfaltungssätze nicht als „ausgewiesen“ gekennzeichnet: `ausnahme_auch_bei_umgehung`, `ausnahme_macht_frei` (Ktn, NÖ), `hof_ist_landwirtschaft`, `erfasst`, `cousin_nicht`, `schwiegerkind_zaehlt`, `ohne_bestaetigung_unterliegt`, `feld_zwischen_ehegatten`; mehrere stehen in der Modultabelle. `litD` ist dort als „Satz“ genannt, ist aber eine def. Fix: kennzeichnen bzw. Tabelle ändern.
14. KGVG/Genehmigung.lean „Nicht modelliert“: `ergebnis` „kann dort ‚genehmigungspflichtig‘ sagen“: diesen Ausgang gibt es nicht; „`.versagen` oder `.offen`“.
15. Schwiegerkind-Docstring: „Partner eines Partners (Stufe Z 1 „sowie deren“ gibt es nicht)“ ist unverständlich. Fix: „Z 1 hat kein ‚sowie deren‘“. Fragen: „naher Angehöriger“ steht so nicht im Text (‚…‘ verwenden).

## Geprüft ohne Befund
- Normzitate der vier Module (maschinell gegen die Texte; nur die Beugung in Nr. 15).
- LVwG Kärnten KLVwG-S3-1707/8/2024 (24. 2. 2025, ECLI, Stiefkind, ordentliche Revision unzulässig); LVwG Bgld E 124/10/2021.004/006 (17. 1. 2022, ECLI, Rechtssatz); LVwG NÖ AV-868/001-2016; VwGH Ra 2021/11/0032.
- Grenztage der `stichtag`-Funktionen, Wohnwagen 31. 7./1. 8., lit f Umkehrrichtung `offen`, OÖ Grade 2/3/4, NÖ § 3 Z 1, § 5 Abs 1 Z 1/2, Bgld § 2 Abs 5/6.
- „Ohne Wirkung“ nachgelesen: K § 17 (stimmt), OÖ § 3 (entfallen, stimmt), K § 13 (stimmt nicht, Nr. 1), NÖ § 14 (im Kopf berücksichtigt). OÖ § 4 ab 2027: lit d unverändert.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | `frage_ktn_hofuebergabe`: Antwort nennt jetzt § 13 Abs 2 lit c. |
| 2 | Docstring von `halber_hof_nicht` sagt nur noch, was der Satz beweist. |
| 3 | `Objekt.auslaendisch` (NÖ) und der Parameter in `BglGVG.Ausnahmen.unterliegt` meinen nur nicht gleichgestellte Personen; so beschrieben. |
| 4 | `OoeGVG.Ausnahmen.ergebnis`: ab 1. Jänner 2027 `none`, soweit § 4 zu prüfen wäre. |
| 5 | `unterliegt` heißt `nichtAusgenommen`; Docstring sagt, dass Abs 2 nicht geprüft ist. |
| 6 | `litD` verlangt die Eigentumsübertragung als Eingabe; ein Stichtag wird nicht gerechnet, im Docstring genannt. |
| 7 | `lebensgefaehrten` verlangt die ununterbrochene Gemeinschaft als Eingabe, mit Beispiel. |
| 8 | Kopf (Burgenland) entscheidet die Aussetzung nicht mehr mit. |
| 9 | Ehegatte und eingetragener Partner: nur ohne Miterwerb (`familienAusnahme`). |
| 10, 11 | Als Lesarten im Kopf (Kärnten) genannt. |
| 12 | Fassungsdatum in den Antworten. |
| 13 | Entfaltungssätze als ausgewiesen gekennzeichnet; Modultabelle auf andere Sätze umgestellt. |
| 14, 15 | Text berichtigt. |

Keine Funde der Klasse 1 oder 2 offen.
