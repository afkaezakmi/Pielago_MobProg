# Discussion Answer

In newsfeed_card.dart, I made the image dynamic by giving NewsFeedCard a nullable String? imageAsset field and wrapping the image widget in a simple if imageAsset != null check inside the Column. Whenever a post has an image path, it rounds the corners with ClipRRect and loads the photo through Image.asset, while an errorBuilder shows a grey placeholder instead of crashing if the file is missing or broken. If imageAsset is null on a text-only post, Flutter skips the image completely so the card automatically adjusts to what each post actually has. This keeps the newsfeed layout clean and avoids leaving awkward blank spaces on posts without photos, making the same card reusable for both text-only updates and image posts. 

