import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({Key? key}) : super(key: key);

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _searchResults = [
    {
      'username': 'danielavillalba',
      'name': 'Daniela Villalba',
      'avatar': "https://t3.ftcdn.net/jpg/02/22/85/16/360_F_222851624_jfoMGbJxwRi5AWGdPgXKSABMnzCQo9RN.jpg",
      'following': false
    },
    {
      'username': 'demisjewels',
      'name': 'Demis Jewelry and Watchmaking',
      'avatar': "https://cdn2.psychologytoday.com/assets/styles/manual_crop_4_3_1200x900/public/field_blog_entry_images/2018-09/shutterstock_648907024.jpg?itok=eaVcXTz5",
      'following': false
    },
    {
      'username': 'gabrielcali',
      'name': 'Gabriel Cali',
      'avatar':  "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cGVyc29ufGVufDB8fDB8fHww",
      'following': false
    },
    {
      'username': 'gabyhawryluk',
      'name': 'Gabriela Hawryluk',
      'avatar':  "https://www.yourtango.com/sites/default/files/image_blog/2024-10/signs-genuinely-kind-person-cant-be-faked.png",
      'following': true
    },
    {
      'username': 'gladyshawryluk',
      'name': 'Gladys Hawryluk',
      'avatar':  "https://plus.unsplash.com/premium_photo-1690407617542-2f210cf20d7e?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cGVyc29ufGVufDB8fDB8fHww",
      'following': false
    },
    {
      'username': 'intelinnovation',
      'name': 'Intel Innovation',
      'avatar': "https://s3-symbol-logo.tradingview.com/intel--600.png",
      'following': false
    },
    {
      'username': 'javianabeautyspa',
      'name': 'Javiana Beauty Spa',
      'avatar':  "https://a.espncdn.com/combiner/i?img=/i/headshots/college-football/players/full/5152030.png",
      'following': false
    },
    {
      'username': 'melinavillalba',
      'name': 'Melina Villalba',
      'avatar': 'https://static.vecteezy.com/system/resources/previews/026/408/485/non_2x/man-lifestyle-portrait-hipster-serious-t-shirt-isolated-person-white-background-american-smile-confident-fashion-photo.jpg',
      'following': false
    },
    {
      'username': 'nvidia',
      'name': 'Nvidia GeForce RTX',
      'avatar': 'https://yt3.googleusercontent.com/btm1_PK-7VRUr9GY2D0UV_2XfbUZPBjghyptjSO1crsfN86HyTYDWPmUbq7JxC3H0Lxe_s067nA=s900-c-k-c0x00ffffff-no-rj',
      'following': false
    },
    {
      'username': 'pablohawryluk',
      'name': 'Oscar Pablo Hawryluk',
      'avatar': 'https://t3.ftcdn.net/jpg/01/59/16/06/360_F_159160697_bL88j66SSnOUeT8ncnbVZRKegwbXBH1c.jpg',
      'following': false
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(color: Colors.grey[600]),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.close, color: Colors.grey[600]),
                            onPressed: () {
                              setState(() {
                                _searchController.clear();
                              });
                            },
                          )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  onChanged: (value) {
                    setState(() {});
                  },
                ),
              ),
            ),

            // Search Results List
            Expanded(
              child: ListView.builder(
                itemCount: _searchResults.length,
                itemBuilder: (context, index) {
                  return _buildSearchResultItem(_searchResults[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResultItem(Map<String, dynamic> user) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 27,
            backgroundColor: Colors.grey[300],
            backgroundImage: NetworkImage(user['avatar']),
          ),
          const SizedBox(width: 12),
          
          // Username and Name
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user['username'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        user['name'],
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (user['following'])
                      Row(
                        children: [
                          Text(
                            ' • ',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            'Following',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
          
          // Close Button
          IconButton(
            icon: Icon(
              Icons.close,
              color: Colors.grey[600],
              size: 20,
            ),
            onPressed: () {
              setState(() {
                _searchResults.removeWhere(
                  (item) => item['username'] == user['username']
                );
              });
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}