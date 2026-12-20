---
name: image-handling
description: "Käytä kun suunnitellaan kuvat, alt-tekstit, optimointi tai lähde- ja lupatiedot. Noudattaa downloaded-images-only-sääntöä. Älä käytä kun kuvat on jo ladattu (parts-researcher, json-content-maintenance)."
---

# Skill: image-handling

## Kuvaus

Kuvien optimointi, alt-tekstit kieliskohtaisina, lähde ja lupatiedot.

## Vaatimukset

1. Kuvat ladataan internetistä alkuperäisinä (ei tekoälyllä).
2. Kuvia ei saa generoida millään tekoälyominaisudella.
3. Alt-tekstit rikastetaan kieliskohtaisina (fi/en).
4. Lähde ja lupatiedot kirjoitetaan kuvatietueille.
5. Kuvat tallennetaan `sources/-`kansioon (alkuperäinen) ja optimoitu kopio `public/images/parts/-`kansioon.
6. Jos kuvaa ei voida ladata käyttöoikeuksin, tietue on `image_status: missing`.

## Menettely

1. Lataa kuva internetistä laillisesti (käyttöoikeudet vahvistettu).
2. Optimoi kuvat (pieniä kokoja) kielikohtaisesti.
3. Kirjoita alt-tekstit ja lähde/lupatiedot.

## Tiedostot

- `.claude/rules/downloaded-images-only.md`
- `.claude/rules/copyright-and-licensing.md`

## Huomio

Tarkista käyttöoikeudet ja lähde ennen tallennusta (ks. source-validation).